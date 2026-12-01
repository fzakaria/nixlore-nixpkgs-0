From: "cfinn68916" <cfinn68916@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overpass-api: init at 0-unstable-2026-10-29
Date: Tue, 01 Dec 2026 02:05:14 +0000
Message-ID: <595836.c7298218997@nixpkgs.nixlore.dev>
In-Reply-To: <595836@nixpkgs.nixlore.dev>
References: <595836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595836#issuecomment-7298218997
X-GitHub-Login: cfinn68916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Also, here's the test scripts I've been using. I'm not sure if they could be added to the package because they require the network to connect to download the diff and `.osm.pbf` files to seed the database. If the test environment is implemented as a isolated network namespace it might be possible to add in a mini http server and some example diffs/extracts to run the tests.

The first one imports the OSM data for the US Virgin Islands into the database
```
nix-build nixpkgs/ -A overpass-api
rm -rf test_database/ # remove old database
mkdir -p test_database/{db/rules,diff}

cat <<EOF >> test_database/db/rules/areas_delta.osm3s
<?xml version="1.0" encoding="UTF-8"?>
<osm-script timeout="86400" element-limit="4294967296">

<union>
  <query type="relation">
    <changed since="{{area_version}}" until="{{area_version}}"/>
    <has-kv k="type" v="multipolygon"/>
    <has-kv k="name"/>
  </query>
  <query type="relation">
    <changed since="{{area_version}}" until="{{area_version}}"/>
    <has-kv k="type" v="boundary"/>
    <has-kv k="name"/>
  </query>
  <query type="relation">
    <changed since="{{area_version}}" until="{{area_version}}"/>
    <has-kv k="admin_level"/>
    <has-kv k="name"/>
  </query>
  <query type="relation">
    <changed since="{{area_version}}" until="{{area_version}}"/>
    <has-kv k="postal_code"/>
  </query>
  <query type="relation">
    <changed since="{{area_version}}" until="{{area_version}}"/>
    <has-kv k="addr:postcode"/>
  </query>
</union>
<foreach into="pivot">
  <union>
    <recurse type="relation-way" from="pivot"/>
    <recurse type="way-node"/>
  </union>
  <make-area pivot="pivot" return-area="no"/>
</foreach>

</osm-script>
EOF

cat <<EOF >> test_database/db/rules/areas.osm3s
<?xml version="1.0" encoding="UTF-8"?>
<osm-script timeout="86400" element-limit="4294967296">
<union>
  <query type="relation">
    <has-kv k="type" v="multipolygon"/>
    <has-kv k="name"/>
  </query>
  <query type="relation">
    <has-kv k="type" v="boundary"/>
    <has-kv k="name"/>
  </query>
  <query type="relation">
    <has-kv k="admin_level"/>
    <has-kv k="name"/>
  </query>
  <query type="relation">
    <has-kv k="postal_code"/>
  </query>
  <query type="relation">
    <has-kv k="addr:postcode"/>
  </query>
</union>
<foreach into="pivot">
  <union>
    <recurse type="relation-way" from="pivot"/>
    <recurse type="way-node"/>
  </union>
  <make-area pivot="pivot" return-area="no"/>
</foreach>

</osm-script>
EOF


./result/bin/overpass_import_osm_data \
  --db-dir=$PWD/test_database/db \
  --diff-dir=$PWD/test_database/diff \
  --diff-url=https://download.geofabrik.de/north-america/us/us-virgin-islands/updates \
  --data-source=https://download.geofabrik.de/north-america/us/us-virgin-islands/us-virgin-islands-261101.osm.pbf \
  --meta=no
```
This one then runs the dispatcher on the database
```
export OVERPASS_REPLICATE_ID=auto
export OVERPASS_UPDATE_FREQUENCY=86357
export OVERPASS_AREAS=yes;
./result/bin/overpass_run_osm3s \
  --db-dir=$PWD/test_database/db \
  --diff-dir=$PWD/test_database/diff \
  --diff-url=https://download.geofabrik.de/north-america/us/us-virgin-islands/updates \
  --meta=no
```
This one can be used to verify that the dispatcher is working. It should print a bunch of restaurant locations in the US Virgin Islands in a json format. Also, you can make sure it is fetching and applying diffs correctly by checking if the timestamp at the start is from the last ~48 hrs.
```
echo '[out:json];nwr[amenity=restaurant];out;' | ./result/bin/overpass_osm3s_query
```
