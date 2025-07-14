From: "mccurdyc" <mccurdyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: envoy: with `wasmRuntime` set to v8 (upstream default) or wasmtime fails to build
Date: Mon, 14 Jul 2025 11:35:35 +0000
Message-ID: <425065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425065
X-GitHub-Login: mccurdyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I'm assuming this is precisely why the default `wasmRuntime` is set to `wamr` in nixpkgs. I'd like to use Envoy's support for either v8 or wasmtime as the wasm runtime.

I've confirmed this issue exists for (stable) nixpkgs 25.05 and HEAD (80efaa1).

When I try to build Envoy with a wasm runtime other than the default in the inputs (wamr), builds fail.

I am really trying to use `wasmtime` as the runtime, but I've confirm that builds fail for v8 also (maybe should be separate issues since they will likely have very different patches / solutions (feel free to tell me to open separate issues).

### Steps to reproduce
```
git checkout 80efaa1 (or 
cd pkgs/by-name/en/envoy

# without wasmRuntime set succeeds
[mccurdyc@nuc] [by-name/en/envoy] [[?] HEAD(80efaa1)] [!!!]
07:36:25 %% nix-build -I nixpkgs=../../../.. -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'

# with wasmRuntime set to "v8" fails
[mccurdyc@nuc] [by-name/en/envoy] [[?] HEAD(80efaa1)] [!!!]
07:36:25 %% nix-build -I nixpkgs=../../../.. -E 'with import <nixpkgs> {}; callPackage ./package.nix {wasmRuntime="v8";}'

# with wasmRuntime set to "wasmtime" fails
[mccurdyc@nuc] [by-name/en/envoy] [[?] HEAD(80efaa1)] [!!!]
07:36:25 %% nix-build -I nixpkgs=../../../.. -E 'with import <nixpkgs> {}; callPackage ./package.nix {wasmRuntime="wasmtime";}'
```
### Expected behaviour

envoy binary builds with wasm support

### Screenshots

_No response_

### Relevant log output
```console
# with wasmRuntime set to "v8" fails
[mccurdyc@nuc] [by-name/en/envoy] [[?] HEAD(80efaa1)] [!!!]
07:36:25 %% nix-build -I nixpkgs=../../../.. -E 'with import <nixpkgs> {}; callPackage ./package.nix {wasmRuntime="v8";}'

ERROR: /build/source-patched/WORKSPACE:17:19: //external:wee8 depends on @v8//:wee8 in repository @v8 which failed to fetch. no such package '@v8//': java.io.IOException: Err
or downloading [https://storage.googleapis.com/envoyproxy-wee8/v8-10.7.193.13.tar.gz] to /build/output/external/v8/temp15565541034173728275/v8-10.7.193.13.tar.gz: Unknown hos
t: storage.googleapis.com                                                                                                                                                     
ERROR: Analysis of target '//source/exe:envoy-static' failed; build aborted:                                                                                                  
INFO: Elapsed time: 6.066s                                                                                                                                         
INFO: 0 processes.                                                                                                                                                 
FAILED: Build did NOT complete successfully (993 packages loaded, 15131 targets configured)                                                                                   
                                                                                                                                                                   
error: builder for '/nix/store/500pffdmfjdnvrva8j0jj5blim12sc7s-envoy-1.34.2.drv' failed with exit code 1;                                                         
       last 25 log lines:                                                                                                                                          
       > Analyzing: target //source/exe:envoy-static (900 packages loaded, 9241 targets configured)                                                                
       > INFO: Repository v8 instantiated at:                                                                                                                      
       >   /build/source-patched/WORKSPACE:17:19: in <toplevel>                                                                                                    
       >   /build/source-patched/bazel/repositories.bzl:189:8: in envoy_dependencies                                                                               
       >   /build/source-patched/bazel/repositories.bzl:709:26: in _v8                                                                                                        
       >   /build/source-patched/bazel/repositories.bzl:55:23: in external_http_archive                                                                                       
       >   /build/output/external/envoy_api/bazel/envoy_http_archive.bzl:16:17: in envoy_http_archive                                                                         
       > Repository rule http_archive defined at:                                      
       >   /build/output/external/bazel_tools/tools/build_defs/repo/http.bzl:372:31: in <toplevel>                                                                            
       > WARNING: Download from https://storage.googleapis.com/envoyproxy-wee8/v8-10.7.193.13.tar.gz failed: class com.google.devtools.build.lib.bazel.repository.downloader.U
nrecoverableHttpException Unknown host: storage.googleapis.com                         
       > ERROR: An error occurred during the fetch of repository 'v8':                                                                                                        
       >    Traceback (most recent call last):                                         
       >     File "/build/output/external/bazel_tools/tools/build_defs/repo/http.bzl", line 132, column 45, in _http_archive_impl                                             
       >            download_info = ctx.download_and_extract(                                                                                                                 
       > Error in download_and_extract: java.io.IOException: Error downloading [https://storage.googleapis.com/envoyproxy-wee8/v8-10.7.193.13.tar.gz] to /build/output/externa
l/v8/temp15565541034173728275/v8-10.7.193.13.tar.gz: Unknown host: storage.googleapis.com                                                                                     
       > ERROR: /build/source-patched/WORKSPACE:17:19: fetching http_archive rule //external:v8: Traceback (most recent call last):                                           
       >     File "/build/output/external/bazel_tools/tools/build_defs/repo/http.bzl", line 132, column 45, in _http_archive_impl                                             
       >            download_info = ctx.download_and_extract(                                                                                                                 
       > Error in download_and_extract: java.io.IOException: Error downloading [https://storage.googleapis.com/envoyproxy-wee8/v8-10.7.193.13.tar.gz] to /build/output/externa
l/v8/temp15565541034173728275/v8-10.7.193.13.tar.gz: Unknown host: storage.googleapis.com                                                                                     
       > ERROR: /build/source-patched/WORKSPACE:17:19: //external:wee8 depends on @v8//:wee8 in repository @v8 which failed to fetch. no such package '@v8//': java.io.IOExcep
tion: Error downloading [https://storage.googleapis.com/envoyproxy-wee8/v8-10.7.193.13.tar.gz] to /build/output/external/v8/temp15565541034173728275/v8-10.7.193.13.tar.gz: Un
known host: storage.googleapis.com         
       > ERROR: Analysis of target '//source/exe:envoy-static' failed; build aborted:                                                                                         
       > INFO: Elapsed time: 6.066s                                                    
       > INFO: 0 processes.                
       > FAILED: Build did NOT complete successfully (993 packages loaded, 15131 targets configured)
```
```console
[mccurdyc@nuc] [by-name/en/envoy] [[?] HEAD(80efaa1)] [!!!]
07:40:03 %% nix-build -I nixpkgs=../../../.. -E 'with import <nixpkgs> {}; callPackage ./package.nix {wasmRuntime="wasmtime";}'
...
WARNING: Download from https://github.com/bytecodealliance/wasmtime/archive/v24.0.2.tar.gz failed: class com.google.devtools.build.lib.bazel.repository.downloader.UnrecoverableHttpException Unknown host: github.com
ERROR: An error occurred during the fetch of repository 'com_github_wasmtime':
   Traceback (most recent call last):
        File "/build/output/external/bazel_tools/tools/build_defs/repo/http.bzl", line 132, column 45, in _http_archive_impl
                download_info = ctx.download_and_extract(
Error in download_and_extract: java.io.IOException: Error downloading [https://github.com/bytecodealliance/wasmtime/archive/v24.0.2.tar.gz] to /build/output/external/com_github_wasmtime/temp10750200461070782476/v24.0.2.tar.gz: Unknown host: github.com
ERROR: /build/source-patched/WORKSPACE:17:19: fetching http_archive rule //external:com_github_wasmtime: Traceback (most recent call last):
        File "/build/output/external/bazel_tools/tools/build_defs/repo/http.bzl", line 132, column 45, in _http_archive_impl
                download_info = ctx.download_and_extract(
Error in download_and_extract: java.io.IOException: Error downloading [https://github.com/bytecodealliance/wasmtime/archive/v24.0.2.tar.gz] to /build/output/external/com_github_wasmtime/temp10750200461070782476/v24.0.2.tar.gz: Unknown host: github.com
ERROR: /build/source-patched/WORKSPACE:17:19: //external:wasmtime depends on @com_github_wasmtime//:wasmtime_lib in repository @com_github_wasmtime which failed to fetch. no such package '@com_github_wasmtime//': java.io.IOException: Error downloading [https://github.com/bytecodealliance/wasmtime/archive/v24.0.2.tar.gz] to /build/output/external/com_github_wasmtime/temp10750200461070782476/v24.0.2.tar.gz: Unknown host: github.com
ERROR: Analysis of target '//source/exe:envoy-static' failed; build aborted: 
INFO: Elapsed time: 6.404s
INFO: 0 processes.
FAILED: Build did NOT complete successfully (1060 packages loaded, 22916 targets configured)

error: builder for '/nix/store/mpn7ydgicqfzfqncy38ig8xlw12sqm87-envoy-1.34.2.drv' failed with exit code 1;
       last 25 log lines:
       > Analyzing: target //source/exe:envoy-static (867 packages loaded, 10383 targets configured)
       > INFO: Repository com_github_wasmtime instantiated at:
       >   /build/source-patched/WORKSPACE:17:19: in <toplevel>
       >   /build/source-patched/bazel/repositories.bzl:246:25: in envoy_dependencies
       >   /build/source-patched/bazel/repositories.bzl:883:26: in _com_github_wasmtime
       >   /build/source-patched/bazel/repositories.bzl:55:23: in external_http_archive
       >   /build/output/external/envoy_api/bazel/envoy_http_archive.bzl:16:17: in envoy_http_archive
       > Repository rule http_archive defined at:
       >   /build/output/external/bazel_tools/tools/build_defs/repo/http.bzl:372:31: in <toplevel>
       > WARNING: Download from https://github.com/bytecodealliance/wasmtime/archive/v24.0.2.tar.gz failed: class com.google.devtools.build.lib.bazel.repository.downloader.UnrecoverableHttpException Unknown host: github.com
       > ERROR: An error occurred during the fetch of repository 'com_github_wasmtime':
       >    Traceback (most recent call last):
       >     File "/build/output/external/bazel_tools/tools/build_defs/repo/http.bzl", line 132, column 45, in _http_archive_impl
       >            download_info = ctx.download_and_extract(
       > Error in download_and_extract: java.io.IOException: Error downloading [https://github.com/bytecodealliance/wasmtime/archive/v24.0.2.tar.gz] to /build/output/external/com_github_wasmtime/temp10750200461070782476/v24.0.2.tar.gz: Unknown host: github.com
       > ERROR: /build/source-patched/WORKSPACE:17:19: fetching http_archive rule //external:com_github_wasmtime: Traceback (most recent call last):
       >       File "/build/output/external/bazel_tools/tools/build_defs/repo/http.bzl", line 132, column 45, in _http_archive_impl
       >            download_info = ctx.download_and_extract(
       > Error in download_and_extract: java.io.IOException: Error downloading [https://github.com/bytecodealliance/wasmtime/archive/v24.0.2.tar.gz] to /build/output/external/com_github_wasmtime/temp10750200461070782476/v24.0.2.tar.gz: Unknown host: github.com
       > ERROR: /build/source-patched/WORKSPACE:17:19: //external:wasmtime depends on @com_github_wasmtime//:wasmtime_lib in repository @com_github_wasmtime which failed to fetch. no such package '@com_github_wasmtime//': java.io.IOException: Error downloading [https://github.com/bytecodealliance/wasmtime/archive/v24.0.2.tar.gz] to /build/output/external/com_github_wasmtime/temp10750200461070782476/v24.0.2.tar.gz: Unknown host: github.com
       > ERROR: Analysis of target '//source/exe:envoy-static' failed; build aborted:
       > INFO: Elapsed time: 6.404s
       > INFO: 0 processes.
       > FAILED: Build did NOT complete successfully (1060 packages loaded, 22916 targets configured)
```
### Additional context

This is my start at a fix - https://github.com/NixOS/nixpkgs/pull/425071

I've been trying to fix this without help for a few weeks (https://www.mccurdyc.dev/posts/2025/06/building-envoy-from-source/), but this is my first serious derivation and I could use some help.

I'd like to own this as I feel I'm kinda(?) close, but I could just use some nix derivation expertise / guidance! 😄

I see this old bug that MAY help me https://github.com/NixOS/nixpkgs/issues/158076

### System metadata
```bash
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250605.4792576`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/0sg4h9ihh33mpg0lsc8idsir4zb9p2xj-source`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425065
