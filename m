From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: "Can't open Firefox because a copy of Firefox is already open" error when running on MacOS Golden Gate Developer Beta 2+
Date: Sat, 11 Jul 2026 14:17:31 +0000
Message-ID: <535123.c4946651555@nixpkgs.nixlore.dev>
In-Reply-To: <535123@nixpkgs.nixlore.dev>
References: <535123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535123#issuecomment-4946651555
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the attached log:

```
error	23:58:08.057214+0100	kernel	1 duplicate report for System Policy: .firefox-old(6254) deny(1) file-write-create /Users/kittysol/Library/Application Support/Firefox/Profiles/default/.parentlock
error	23:58:08.242492+0100	kernel	1 duplicate report for System Policy: .firefox-old(6254) deny(1) file-write-create /Users/kittysol/Library/Application Support/Firefox/Profiles/default/.parentlock
```

Looks like your Firefox is denied write access to profiles directory.

In MacOS 27 [release notes](https://developer.apple.com/documentation/macos-release-notes/macos-27-release-notes), I read this:

- Accessing files in other developer teams’ app data containers and app group containers no longer prompts the user for authorization; such accesses are denied by default and can be managed by the user in Privacy & Security settings. (161835690)
- XProtect may now restrict access to app data that is commonly targeted by malicious software. Accessing files created by other developer teams’ apps may be denied by default but may be managed by the user in Privacy & Security settings. (178668601)

You can try to start Firefox using a temporary directory for its profiles, to confirm if it's the new policy getting in the way.

```
$ mkdir -p /tmp/firefox-profile
$ open -n "/nix/store/lakm5js4b7k6qivf7s6vll0fhag82brk-firefox-152.0/Applications/Firefox.app" \
       --args -no-remote -profile /tmp/firefox-profile
```

If this works, I'm pretty sure it's the new policy.

---

Please attach screenshot of what you see in Privacy & Security settings. If you see `firefox` or `.firefox-old` there, try to enable it and repeat again.

---

If it doesn't help, since you are on the Beta path anyway, I would with latest Beta 3 too.
