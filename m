From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: multiple fixes
Date: Fri, 02 Oct 2026 20:53:04 +0000
Message-ID: <569264.c5961301687@nixpkgs.nixlore.dev>
In-Reply-To: <569264@nixpkgs.nixlore.dev>
References: <569264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569264#issuecomment-5961301687
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Arch Linux patch somehow manages to yield:

```text
CMake Error at src/rgw/CMakeLists.txt:476 (add_executable):
  The inter-target dependency graph, for the target "radosgw", contains the
  following strongly connected component (cycle):

    group "RESCAN:{rgw_a,rgw_common}"
      depends on group "RESCAN:{rgw_a,rgw_common}"
      depends on "dbstore"
    "dbstore"
      depends on group "RESCAN:{rgw_a,rgw_common}"
      depends on "dbstore_lib"
      depends on "sqlite_db"
    "dbstore_lib"
      depends on group "RESCAN:{rgw_a,rgw_common}"
    "sqlite_db"
      depends on group "RESCAN:{rgw_a,rgw_common}"
      depends on "dbstore_lib"
```

Putting this in draft state for now -.-

I am kind of lost right now.
