From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: symlinkJoin: breaks with `__structuredAttrs = true;`
Date: Thu, 16 Apr 2026 07:27:28 +0000
Message-ID: <510434.c4258161457@nixpkgs.nixlore.dev>
In-Reply-To: <510434@nixpkgs.nixlore.dev>
References: <510434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510434#issuecomment-4258161457
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect `passAsFiles` is being used to avoid shell argument length limits; but it's odd that they then do `$(cat $pathsPath)` as this reads the file content into an arguments list...

Your patch looks conceptually fine, but we can avoid the nix expression string interpolation by doing a build-time check instead. Something like
```sh
[ -n "$__structuredAttrs" ] || {
  mapfile -d " " -t paths < "$pathsPath"
}
for i in "${paths[@]}"; do
```
Yes, that means a mass rebuild. But I think it's worth it.
