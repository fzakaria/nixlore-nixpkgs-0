From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniserve: use system zstd
Date: Fri, 30 Oct 2026 01:14:18 +0000
Message-ID: <580745.r5706976392@nixpkgs.nixlore.dev>
In-Reply-To: <580745@nixpkgs.nixlore.dev>
References: <580745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580745#pullrequestreview-5706976392
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

buildPhase succeeds, but fails in the checkPhase:
```
failures:

---- uploading_files_is_prevented stdout ----
[miniserve stdout] miniserve v0.35.0
[miniserve stdout] Fri, 30 Oct 2026 01:12:57 +0000 [INFO] starting 4 workers
[miniserve stdout] Bound to [::]:33477, 0.0.0.0:33477
[miniserve stdout] Serving path /build/.tmp49DTAo
[miniserve stdout] Available at (non-exhaustive list):
[miniserve stdout]     http://127.0.0.1:33477
[miniserve stdout]     http://[::1]:33477
[miniserve stdout]
[miniserve stdout] Fri, 30 Oct 2026 01:12:57 +0000 [INFO] Actix runtime found; starting in Actix runtime
[miniserve stdout] Fri, 30 Oct 2026 01:12:57 +0000 [INFO] starting service: "actix-web-service-[::]:33477", workers: 4, listening on: [::]:33477
[miniserve stdout] Fri, 30 Oct 2026 01:12:57 +0000 [INFO] starting service: "actix-web-service-0.0.0.0:33477", workers: 4, listening on: 0.0.0.0:33477
[miniserve stdout] Fri, 30 Oct 2026 01:12:57 +0000 [INFO] 127.0.0.1 "GET / HTTP/1.1" 200 15997 "-" "-" 0.002994
[miniserve stdout] Fri, 30 Oct 2026 01:12:57 +0000 [INFO] 127.0.0.1 "POST /upload?path=/ HTTP/1.1" 404 32 "-" "-" 0.000085
[miniserve stderr] Fri, 30 Oct 2026 01:12:57 +0000 [ERROR] Route /upload could not be found
Error: reqwest::Error { kind: Body, url: "http://localhost:33477/upload?path=/", source: SendError { kind: Disconnected } }

---- uploading_files_with_invalid_sha_func_is_prevented::case_3_sha128_hash stdout ----
[miniserve stdout] miniserve v0.35.0
[miniserve stdout] Fri, 30 Oct 2026 01:12:57 +0000 [INFO] starting 4 workers
[miniserve stdout] Bound to [::]:34743, 0.0.0.0:34743
[miniserve stdout] Serving path /build/.tmpZOdMcg
[miniserve stdout] Available at (non-exhaustive list):
[miniserve stdout]     http://127.0.0.1:34743
[miniserve stdout]     http://[::1]:34743
[miniserve stdout]
[miniserve stdout] Fri, 30 Oct 2026 01:12:57 +0000 [INFO] Actix runtime found; starting in Actix runtime
[miniserve stdout] Fri, 30 Oct 2026 01:12:57 +0000 [INFO] starting service: "actix-web-service-[::]:34743", workers: 4, listening on: [::]:34743
[miniserve stdout] Fri, 30 Oct 2026 01:12:57 +0000 [INFO] starting service: "actix-web-service-0.0.0.0:34743", workers: 4, listening on: 0.0.0.0:34743
[miniserve stdout] Fri, 30 Oct 2026 01:12:57 +0000 [INFO] 127.0.0.1 "GET / HTTP/1.1" 200 38190 "-" "-" 0.001372
[miniserve stdout] Fri, 30 Oct 2026 01:12:57 +0000 [INFO] 127.0.0.1 "POST /upload?path=/ HTTP/1.1" 400 139 "-" "-" 0.000124
[miniserve stderr] Fri, 30 Oct 2026 01:12:57 +0000 [ERROR] Invalid HTTP request
[miniserve stderr] Fri, 30 Oct 2026 01:12:57 +0000 [ERROR] caused by: Invalid header value found for 'X-File-Hash-Function'. Supported values are SHA256 or SHA512. Found SHA128.
Error: reqwest::Error { kind: Body, url: "http://localhost:34743/upload?path=/", source: SendError { kind: Disconnected } }


failures:
    uploading_files_is_prevented
    uploading_files_with_invalid_sha_func_is_prevented::case_3_sha128_hash
```
x86_64-linux
