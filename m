From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide(java-users): clean callPackage overrides, by-name some
Date: Fri, 19 Sep 2025 03:32:41 +0000
Message-ID: <443954.c3310401342@nixpkgs.nixlore.dev>
In-Reply-To: <443954@nixpkgs.nixlore.dev>
References: <443954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443954#issuecomment-3310401342
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The big benefit is bringing the related code together. This blog post calls it the "proximity principle": https://kula.blog/posts/proximity_principle/

Someone editing the package will have no idea that it's being built with `temurin-jdk-11` unless they notice that the package is being downloaded during a build, or they always check all-packages.nix before modifying a package.

The other benefits include those that come with being in 'by-name' (including reducing the size of all-packages).

I don't really know whether overrides should be considered  stable interfaces or not.
