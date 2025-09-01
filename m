From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars: work around content-addressed output path shenanigans
Date: Mon, 01 Sep 2025 16:33:36 +0000
Message-ID: <439003.c3242887724@nixpkgs.nixlore.dev>
In-Reply-To: <439003@nixpkgs.nixlore.dev>
References: <439003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439003#issuecomment-3242887724
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's nothing about replaceVars that conflict with content addressed derivations. What conflicts is existing derivation code (in this case, the override named above) that makes assumptions about how store paths are named, and locks in the pre-CA naming algorithm. Hyrum's law applies. This build helper is an innocent bystander. 

As I read it, anyway.
