From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Wed, 22 Oct 2025 15:01:51 +0000
Message-ID: <454213.r3366133091@nixpkgs.nixlore.dev>
In-Reply-To: <454213@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#pullrequestreview-3366133091
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM overall.

Still, i hold my view that the option simpleMode is redundant as services.bentopdf.package has provide sufficient flexibility to remove bentopdf's brand. Maybe you prefer a simple end-user's config like
```
services.bentopdf = {
    enable = true;
    simpleMode = true;
};
```
But i won't bother writting
```
services.bentopdf = {
    enable = true;
    package = pkgs.bentopdf.overrideAttrs { SIMPLE_MODE = true; };
};
``` 
It's alway's harder to remove an option than add one. Keeping the packages/module simpler makes it easier to maintain.

Reviewed-by: qbisi <qbisi@users.noreply.github.com>
