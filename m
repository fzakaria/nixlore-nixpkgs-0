From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoserver: 2.27.2 -> 2.28.1
Date: Tue, 02 Dec 2025 12:18:21 +0000
Message-ID: <452631.c3601753589@nixpkgs.nixlore.dev>
In-Reply-To: <452631@nixpkgs.nixlore.dev>
References: <452631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452631#issuecomment-3601753589
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A geoserver.tests` log:


```
machine: (finished: waiting for success: curl --fail --connect-timeout 2 http://localhost:8080/geoserver 2>&1, in 14.59 seconds)
machine: must succeed: curl --fail --connect-timeout 2 http://localhost:8080/geoserver/ows?service=WMS&version=1.3.0&request=GetCapabilities
machine #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
machine #                                  Dload  Upload   Total   Spent    Left  Speed
machine #   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0100   544   0   544   0     0  4315     0  --:--:-- --:--:-- --:--:--  4352
machine: (finished: must succeed: curl --fail --connect-timeout 2 http://localhost:8080/geoserver/ows?service=WMS&version=1.3.0&request=GetCapabilities, in 0.16 seconds)
machine: must fail: curl --fail --connect-timeout 2 -u admin:geoserver -X GET http://localhost:8080/geoserver/rest/imports
machine #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
machine #                                  Dload  Upload   Total   Spent    Left  Speed
machine #   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
machine # curl: (22) The requested URL returned error: 404
machine: (finished: must fail: curl --fail --connect-timeout 2 -u admin:geoserver -X GET http://localhost:8080/geoserver/rest/imports, in 0.19 seconds)
machine: must fail: curl --fail --connect-timeout 2 -u admin:geoserver -X GET http://localhost:8080/geoserver/rest/monitor/requests.csv
machine #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
machine #                                  Dload  Upload   Total   Spent    Left  Speed
machine #   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
machine # curl: (22) The requested URL returned error: 404
machine: (finished: must fail: curl --fail --connect-timeout 2 -u admin:geoserver -X GET http://localhost:8080/geoserver/rest/monitor/requests.csv, in 0.07 seconds)
Launching geoserver from /nix/store/n3j2bqxxgxrzp2gf4h9wzsal9ab82wyl-geoserver-with-extensions-2.28.1...
machine: waiting for success: curl --fail --connect-timeout 2 http://localhost:8080/geoserver 2>&1
machine: (finished: waiting for success: curl --fail --connect-timeout 2 http://localhost:8080/geoserver 2>&1, in 12.20 seconds)
machine: must succeed: curl --fail --connect-timeout 2 -u admin:geoserver -X GET http://localhost:8080/geoserver/rest/imports
machine #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
machine #                                  Dload  Upload   Total   Spent    Left  Speed
machine #   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0100    14   0    14   0     0    43     0  --:--:-- --:--:-- --:--:--    43
machine: (finished: must succeed: curl --fail --connect-timeout 2 -u admin:geoserver -X GET http://localhost:8080/geoserver/rest/imports, in 0.35 seconds)
machine: must fail: curl --fail --connect-timeout 2 -u admin:geoserver -X GET http://localhost:8080/geoserver/rest/monitor/requests.csv
machine #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
machine #                                  Dload  Upload   Total   Spent    Left  Speed
machine #   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
machine # curl: (22) The requested URL returned error: 404
machine: (finished: must fail: curl --fail --connect-timeout 2 -u admin:geoserver -X GET http://localhost:8080/geoserver/rest/monitor/requests.csv, in 0.14 seconds)
Launching geoserver from /nix/store/f0bnqcp8r1m1zwyh75dkz6wpy1ih511y-geoserver-with-extensions-2.28.1...
machine: waiting for success: curl --fail --connect-timeout 2 http://localhost:8080/geoserver 2>&1
machine: (finished: waiting for success: curl --fail --connect-timeout 2 http://localhost:8080/geoserver 2>&1, in 13.80 seconds)
machine: must succeed: curl --fail --connect-timeout 2 -u admin:geoserver -X GET http://localhost:8080/geoserver/rest/imports
machine #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
machine #                                  Dload  Upload   Total   Spent    Left  Speed
machine #   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
machine # curl: (22) The requested URL returned error: 503
```
