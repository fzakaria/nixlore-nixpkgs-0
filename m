From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: etesync-dav: Internal Server Error when adding account
Date: Wed, 28 Oct 2026 12:52:49 +0000
Message-ID: <580038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580038
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When trying to add an EteSync account via http://localhost:37358/.web/add/, I get "A server error occurred.  Please contact the administrator."  See excerpt of `journalctl --unit=etesync-dav --boot --output=cat --output-fields=MESSAGE` output below.

I suspect that this is a known incompatibility with Radicale 3.3 and newer, cf. https://github.com/etesync/etesync-dav/releases/tag/v0.33.4 and https://github.com/etesync/etesync-dav/blob/ac8bbac81428b917b4f83e652ba08401d86ac710/requirements.txt#L93: NixOS 26.05 tries to run etesync-dav 0.35.1 with radicale 3.7.4.

### Steps to reproduce

1. `services.etesync-dav.enable = true;`
2. Open http://localhost:37358/.web/add/
3. Enter credentials
4. Click "Add"
5. See "A server error occurred.  Please contact the administrator." on the web page

### Minimal reproducer

_No response_

### Expected behaviour

Can add EteSync account.  (NixOS uses supported etesync-dav/radicale combination.)

### Screenshots

_No response_

### Relevant log output

```console
[45823/Thread-7 (process_request_thread)] [ERROR] Exception: Web.post() takes 5 positional arguments but 6 were given
[45823/Thread-7 (process_request_thread)] [ERROR] Traceback (most recent call last):
  File "/nix/store/ib8vifi4nw9rpjlp1x0msjxqqv5xzk4v-radicale-3.7.4/lib/python3.13/site-packages/radicale/app/__init__.py", line 660, in _handle_request
    status, headers, answer, xml_request = function(
                                           ~~~~~~~~^
        environ, base_prefix, path, user, request_info)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/smzkl70fvl64m2wrmgzxhc4dsdv0si48-etesync-dav-0.35.1/lib/python3.13/site-packages/etesync_dav/radicale_main/server.py", line 60, in do_POST
    return self._web.post(environ, base_prefix, path, user, *args, **kwargs)
           ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
TypeError: Web.post() takes 5 positional arguments but 6 were given

[45823/Thread-7 (process_request_thread)] [CRITICAL] POST response status for '/.web/add/' in 1.002 seconds gzip 74 bytes: 500 Internal Server Error
```

### Additional context

This issue appears to be similar to https://github.com/NixOS/nixpkgs/issues/361241.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.05 (Yarara), 26.05.20261025.1f607aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/3kdyk85p180ya894a4qnq41h8hb5b2ig-source`

### Notify maintainers

@Valodim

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
GitHub: https://github.com/NixOS/nixpkgs/issues/580038
