From: "rprije" <rprije@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium,google-chrome,electron: Gets stuck on `Etc/Unknown` (UTC) if `systemd-timedated` sets `/etc/localtime`
Date: Thu, 12 Mar 2026 00:47:14 +0000
Message-ID: <499098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499098
X-GitHub-Login: rprije
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I've found since switching from using `time.timeZone` to `services.tzupdate`, that Google Chrome defaults its timezone to UTC. Checking under the developer tools console I see:

```
Intl.DateTimeFormat().resolvedOptions().timeZone 
'Etc/Unknown'
```

This appears to be because Google Chrome gets confused by the relative symlink tzupdate sets `/etc/localtime` to.

I now have an overlay that fixes this for myself, but it seems like something that could be added to the existing google chrome wrapper with no real downside. Perhaps by using `${TZ:-` instead of what I've done here so that users can override it with their own environment:

```
self: super: {

  # Ensure Google Chrome gets its Timezone updated when tzupdate updates it
  google-chrome = super.google-chrome.overrideAttrs (old: rec {
    postFixup = ''
      ${old.postFixup or ""}

      # Use --run rather than --set because --set insists on wrapping with single quotes
      # preventing it from being executed at run time.
      makeWrapper "$out/share/google/chrome/google-chrome" $out/bin/google-chrome-tz \
        --run "export TZ=\$(${self.coreutils}/bin/test -f /etc/localtime && ${self.coreutils}/bin/readlink /etc/localtime | ${self.gnused}/bin/sed -E 's:.*zoneinfo/::' || echo UTC)"

      # Loop over all .desktop files installed by the package
      for f in $out/share/applications/com.google.Chrome.desktop $out/share/applications/google-chrome.desktop; do
        if [ -f "$f" ]; then
          ${self.gnused}/bin/sed -i -E "s#^Exec=(.*/bin/google-chrome[^ ]*)#Exec=$out/bin/google-chrome-tz#" $f
        fi
      done
    '';
  });
}
```


### Steps to reproduce

Using NixOS, remove any `time.timeZone` configuration. Add `services.tzupdate.enable = true;`. Ensure it takes effect. Restart Chrome. Check `Intl.DateTimeFormat().resolvedOptions().timeZone` in the Google Chrome developer console.

### Expected behaviour

Google Chrome's Timezone should reflect what tzupdate updated the system to

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.70, NixOS, 25.11 (Xantusia), 25.11.20260216.fa56d7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/mkclb2h4khircsldp4ijyx3p8g6xpwqd-source`
```

### Notify maintainers

@iedame 
@mdaniels5757 


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499098
