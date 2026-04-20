From: "sadorowo" <sadorowo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: 1.17.0 -> 1.17.1
Date: Mon, 20 Apr 2026 13:08:14 +0000
Message-ID: <509868.c4281010833@nixpkgs.nixlore.dev>
In-Reply-To: <509868@nixpkgs.nixlore.dev>
References: <509868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509868#issuecomment-4281010833
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be merged and deployed to relevant branches ASAP because there's a bug while migrating from 1.16.0: https://github.com/fosrl/pangolin/issues/2800

for anyone interested, if you have already upgraded and you don't want to deal with this error, add an overlay for this package like this:
```nix
fosrl-pangolin = prev.fosrl-pangolin.overrideAttrs (old: {
  version = "1.17.1";

  src = prev.fetchFromGitHub {
    owner = "fosrl";
    repo = "pangolin";
    tag = "1.17.1";
    sha256 = "sha256-V1yOSFN2g5MHPIXF/UFymgXrfN5tE99cuIFnWpdCVCA=";
  };
});
```
