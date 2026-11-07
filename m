From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediatomb: drop obsolete gerbera config entries
Date: Sat, 07 Nov 2026 17:55:17 +0000
Message-ID: <584242.c6710967265@nixpkgs.nixlore.dev>
In-Reply-To: <584242@nixpkgs.nixlore.dev>
References: <584242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584242#issuecomment-6710967265
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes this is better. Now if I can nerdsnipe you some more, the XML is not well formatted:
if there are more than 2 `toMediaDirectory`, 2nd one hasn't the same indentation.

While troubleshooting why gerbera couldn't access my files I used `gerbera --create-advanced-config` to see what was available. Seems like there is a new setting `media-type="Any" ` that could be supported in `submodule mediaDirectory`
```
  <directory location="/media" mode="inotify" recursive="yes" hidden-files="yes" media-type="Any" />

```
Also Seems like mediatomb was forked/renamed to gerbera in 2018 and gerbera is the default package to since 21.05 so maybe we could rename the service to `services.gerbera` (while keeping the user/group as "mediatomb" to not break setups) ?

I am ok to merge this as-is, let me know if you have interest in any of my ramblings (sry :s )

NB: for my future self and bystanders I've just discovered the `namei` command that helped me troubleshoot why gerbera could not access my media:
```
 namei -l /home/teto/Music
f: /home/teto/Music
drwxr-xr-x root root     /
drwxr-xr-x root root     home
drwx------ teto users    teto  # <-- hoho
drwxr-xr-x teto minidlna Music
```
