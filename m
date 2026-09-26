From: "rwxae" <rwxae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Sat, 26 Sep 2026 15:24:21 +0000
Message-ID: <541813.c5847446820@nixpkgs.nixlore.dev>
In-Reply-To: <541813@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#issuecomment-5847446820
X-GitHub-Login: rwxae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I configure my navidrome agents like this and I noticed that audiomuse plugin is missing `bundleName`.

```nix
Agents = builtins.concatStringsSep "," [
  audiomuseai.bundleName
  apple-music.bundleName
  "lastfm"
  "listenbrainz"
];
```

```sh
 error: attribute 'bundleName' missing
 at /etc/nixos/services/navidrome.nix:25:9:
     24|       Agents = builtins.concatStringsSep "," [
     25|         audiomuseai.bundleName
       |         ^
     26|         apple-music.bundleName
```
