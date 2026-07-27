From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nginx: rejects configs which rely on `add_header_inherit`
Date: Mon, 27 Jul 2026 22:13:00 +0000
Message-ID: <546462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546462
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I've been trying to add `Cache-Control: immutable` headers to static assets on my Nextcloud instance, [loosely following the upstream example](https://docs.nextcloud.com/server/stable/admin_manual/installation/nginx.html), with the intention of contributing this back to nixpkgs.

The Nginx module first rejected a configuration with

```
if ($arg_v) {
  add_header Cache-Control immutable;
}
```

in the assets location, because this overrides the other headers which were defined at a higher level of the config. That is correct. So I changed it to


```
if ($arg_v) {
  add_header Cache-Control immutable;
  add_header_inherit merge;
}
```

which should allow the header to be merged with the other existing headers.

However, the checks are provided by gixy, which is [very infrequently updated](https://github.com/yandex/gixy/commits/master/). It does not understand `add_header_inherit`, which is a relatively new feature, so it continues to reject the configuration.

I could not find any way to bypass the checks.

### Steps to reproduce

1. Create a configuration which fails the check described [here](https://github.com/yandex/gixy/blob/master/docs/en/plugins/addheaderredefinition.md).
2. Add an `add_headers_inherit` directive which should fix it.

### Expected behaviour

Valid configurations should not be rejected.

Either gixy should not be used by default, or there should be an option to disable it.

### Screenshots

_No response_

### Relevant log output

```console
nginx.conf> ==================== Results ===================
nginx.conf> 
nginx.conf> >> Problem: [add_header_redefinition] Nested "add_header" drops parent headers.
nginx.conf> Description: "add_header" replaces ALL parent headers. See documentation: http://nginx.org/en/docs/http/ngx_http_headers_module.html#add_header
nginx.conf> Additional info: https://github.com/yandex/gixy/blob/master/docs/en/plugins/addheaderredefinition.md
nginx.conf> Reason: Parent headers "x-frame-options", "x-content-type-options" was dropped in current level
nginx.conf> Pseudo config:
nginx.conf> 
nginx.conf> server {
nginx.conf>     server_name nextcloud.danth.me;
nginx.conf> 
nginx.conf>     location ~ \.(?:css|js|mjs|svg|gif|ico|jpg|jpeg|png|webp|wasm|tflite|map|html|ttf|bcmap|mp4|webm|ogg|flac)$ {
nginx.conf> 
nginx.conf>             if ($arg_v) {
nginx.conf>                     add_header Cache-Control immutable;
nginx.conf>             }
nginx.conf>     }
nginx.conf>     add_header X-Content-Type-Options nosniff;
nginx.conf>     add_header X-Robots-Tag noindex, nofollow;
nginx.conf>     add_header X-Permitted-Cross-Domain-Policies none;
nginx.conf>     add_header X-Frame-Options sameorigin;
nginx.conf>     add_header Referrer-Policy no-referrer;
nginx.conf>     add_header Strict-Transport-Security max-age=15552000; includeSubDomains always;
nginx.conf> }
nginx.conf> 
nginx.conf> ==================== Summary ===================
nginx.conf> Total issues:
nginx.conf>     Unspecified: 0
nginx.conf>     Low: 0
nginx.conf>     Medium: 1
nginx.conf>     High: 0
nginx.conf> 
nginx.conf> \n\nThis can be caused by combining multiple incompatible services on the same hostname.\n\nFull merged config:\n\n
```

### Additional context

See also #454918

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.39, NixOS, 26.11 (Zokor), 26.11.20260719.241313f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/7j1q60m17gf95k3s0gk2qvjqygnp1q36-source`

### Notify maintainers

@helsinki-Jo @Ma27 @leona-ya

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/546462
