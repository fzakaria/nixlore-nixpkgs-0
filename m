From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatterino: fix git commit display
Date: Sat, 23 Aug 2025 11:08:00 +0000
Message-ID: <435434.rc2295770315@nixpkgs.nixlore.dev>
In-Reply-To: <435434.r3147732144@nixpkgs.nixlore.dev>
References: <435434@nixpkgs.nixlore.dev> <435434.r3147732144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435434#discussion_r2295770315
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatterino2/fetcher.nix b/pkgs/by-name/ch/chatterino2/fetcher.nix

this really not worth having an abstraction
```nix
fetchFromGitHub {
  owner = "Chatterino";
  repo = "chatterino2";
  tag = "v${finalAttrs.version}";
  hash = "sha256-IHnMKlWPowJdd+pmpi2w438bjpy4nvAGewfm7Nvdy0k=";
  fetchSubmodules = true;
  leaveDotGit = true;
  postFetch = ''
    git rev-parse --short HEAD > $out/GIT_HASH
    rm -rf $out/.git
  '';
}
```
