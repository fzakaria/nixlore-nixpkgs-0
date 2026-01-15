From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackage: seperate pname and version
Date: Thu, 15 Jan 2026 10:50:26 +0000
Message-ID: <479452.rc2693903716@nixpkgs.nixlore.dev>
In-Reply-To: <479452.rc2693463145@nixpkgs.nixlore.dev>
References: <479452@nixpkgs.nixlore.dev> <479452.rc2693463145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479452#discussion_r2693903716
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix

I looked at it again and I think it's fine to keep out `namePrefix` for `pname`, as long as we keep it for `name`. But I don't think we should do `version = suffix`, because it appends `platform` in some cases - which makes no sense for the version. So I replaced that with `inherit version` instead, but kept the full `suffix` for the `name`.

Pushed those changes, please have a look.
