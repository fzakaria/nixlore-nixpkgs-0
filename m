From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nginxModules.zip
Date: Fri, 09 Oct 2026 05:25:15 +0000
Message-ID: <572000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572000
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

- Build Nginx with Zip module enabled
- Observe build failure

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
gcc -c -pipe  -O -W -Wall -Wpointer-arith -Wno-unused-parameter -Werror -g -I/nix/store/ivcc5hpfzqw21w9k2mq>
        -o objs/addon/nginx-mod-zip-1.3.0/ngx_http_zip_headers.o \
        /build/nginx-mod-zip-1.3.0/ngx_http_zip_headers.c
/build/nginx-mod-zip-1.3.0/ngx_http_zip_module.c: In function 'ngx_http_zip_send_pieces':
/build/nginx-mod-zip-1.3.0/ngx_http_zip_module.c:714:40: error: variable 'pieces_sent' set but not used [-W>
  714 |     ngx_int_t             rc = NGX_OK, pieces_sent = 0;
      |                                        ^~~~~~~~~~~
cc1: all warnings being treated as errors
make[1]: *** [objs/Makefile:2200: objs/addon/nginx-mod-zip-1.3.0/ngx_http_zip_module.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make[1]: Leaving directory '/build/nginx-1.30.5'
make: *** [Makefile:10: build] Error 2
```
### Additional context

You can do this using this simple service file:
```nix
# Mostly copied from the Wiki
{ pkgs }:
{
    services.nginx = {
        enable = true;
        additionalModules = [ pkgs.nginxModules.zip ];
        virtualHosts.localhost = {
            locations."/" = {
                return = "200 '<html><body>It works</body></html>'";
                extraConfig = ''
                    default_type text/html;
                '';
            };
        };
    };
}
```
I have tried this while enabling njs as well (I think it may be a prereq for zip), and it still has the same build error.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.9, NixOS, 26.11 (Zokor), 26.11.20261008.e7439b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/2010s04mqpq7q1kch0ddc9b429s2vh9v-source`

### Notify maintainers

@DutchGerman @friedow
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/572000
