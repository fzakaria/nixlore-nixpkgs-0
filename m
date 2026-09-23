From: "michaelbogdan" <michaelbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?netbox=5F4=5F6:_SSO_login_returns_405_=E2=80=94_built_against_s?= =?utf-8?q?ocial-auth-app-django_6.x,_NetBox_4.6_expects_5.9?=
Date: Wed, 23 Sep 2026 10:56:43 +0000
Message-ID: <566146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566146
X-GitHub-Login: michaelbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

With `services.netbox` using `pkgs.netbox_4_6` (4.6.8) and any python-social-auth backend configured (e.g. `REMOTE_AUTH_BACKEND = "social_core.backends.open_id_connect.OpenIdConnectAuth"`), clicking the SSO button on the login page returns `405 Method Not Allowed` (`Allow: POST`). SSO login is impossible.

NetBox 4.6.8 pins `social-auth-app-django==5.9.0` (requirements.txt), but nixpkgs builds it against `python3Packages.social-auth-app-django` 6.0.1. In 6.0 the begin view (`social_django.views.auth`) is decorated with `@require_POST`, while NetBox 4.6's `netbox/templates/login.html` renders the SSO buttons as plain links:
```html
<a href="{{ backend.url }}" class="btn w-100">
```
Upstream hit the same thing on the 4.7 beta and fixed it only for 4.7, by turning the buttons into POST forms: netbox-community/netbox#23042. (A follow-up for 4.7, netbox-community/netbox#23177, replaces the form submit with a fetch()-driven navigation because Chromium/Safari apply CSP `form-action` to the redirect to the IdP. 4.6 sends no CSP, so a plain POST form is enough there.)

`nixosTests.netbox` doesn't exercise SSO, which is probably why this wasn't caught.

### Steps to reproduce

1. Enable `services.netbox` with `package = pkgs.netbox_4_6;` and:
   ```nix
   services.netbox.settings = {
     REMOTE_AUTH_ENABLED = true;
     REMOTE_AUTH_BACKEND = "social_core.backends.open_id_connect.OpenIdConnectAuth";
     SOCIAL_AUTH_OIDC_ENDPOINT = "https://idp.example/application/o/netbox";
   };
   ```
2. Open `/login/` and click the "OpenID Connect" button (or `curl -i https://<netbox>/oauth/login/oidc/`).
3. The response is `HTTP 405`, `allow: POST`.

### Expected behaviour

The SSO button starts the login and redirects to the identity provider.

### Screenshots

_No response_

### Relevant log output
```console
$ curl -si https://netbox.example/oauth/login/oidc/ | head -2
HTTP/2 405
allow: POST

$ grep -n -B3 "def auth" .../social_django/views.py
19:@never_cache
20:@login_not_required
21:@require_POST
22:@psa(f"{NAMESPACE}:complete")
23:def auth(request, backend):
```
### Additional context

Workaround, confirmed working (SSO login via Authentik succeeds end-to-end with it): patch the template so each button is a POST form with a CSRF token. `?next=` in the action URL keeps working because social_django merges GET and POST params (`request_data(merge=True)`).
```diff
--- a/netbox/templates/login.html
+++ b/netbox/templates/login.html
@@ -86,11 +86,14 @@
             <div class="row">
               {% for backend in auth_backends %}
                 <div class="col">
-                  <a href="{{ backend.url }}" class="btn w-100">
+                  <form action="{{ backend.url }}" method="post">
+                    {% csrf_token %}
+                    <button type="submit" class="btn w-100">
                     {% if backend.icon_name %}<i class="mdi mdi-{{ backend.icon_name }}"></i>
                     {% elif backend.icon_img %}<img src="{{ backend.icon_img }}" height="24"{% if backend.display_name %}class="me-2 sso-icon" {% endif %}/>{% endif %}
                     {{ backend.display_name }}
-                  </a>
+                    </button>
+                  </form>
                 </div>
               {% endfor %}
             </div>
```
applied with
```nix
services.netbox.package = pkgs.netbox_4_6.overrideAttrs (old: {
  patches = old.patches ++ [ ./netbox-sso-login-post.patch ];
});
```
Possible fixes in nixpkgs: carry this patch in `pkgs/by-name/ne/netbox` until 4.7 (like the existing django-tables2 patch), or pin social-auth-app-django 5.9 in netbox's `packageOverrides`. `netbox_4_5` presumably has the same problem, but I haven't checked.

Disclosure: investigated and drafted with Claude Code (Claude Opus 5.5). I reviewed it, and the 405, root cause and workaround were verified on my own NixOS system.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.0, NixOS, 26.11 (Zokor), 26.11.20260922.6774f7b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/zc9xvdvz642n6q20m04ixm30s98m6281-source`

### Notify maintainers

@minijackson @transcaffeine

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566146
