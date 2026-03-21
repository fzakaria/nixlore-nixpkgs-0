From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gephipy: init at 0.0.2
Date: Sat, 21 Mar 2026 06:53:46 +0000
Message-ID: <501711.rc2969239563@nixpkgs.nixlore.dev>
In-Reply-To: <501711.patch.7d3d9514ffea@nixpkgs.nixlore.dev>
References: <501711@nixpkgs.nixlore.dev> <501711.patch.7d3d9514ffea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501711#discussion_r2969239563
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gephipy/default.nix b/pkgs/development/python-modules/gephipy/default.nix

```suggestion
  meta = {
    description = "A wrapper of Gephi toolkit for Python";
    homepage = "https://github.com/gephi/gephipy/";
    maintainers = with lib.maintainers; [ demic-dev ];
    license = lib.licenses.mit;
  };
```
`with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon[^1]. Just prepend `lib.` where necessary

[^1]: `with` before small scopes, like lists, is fine
