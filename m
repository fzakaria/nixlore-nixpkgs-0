From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amp-cli: fails to build in versionCheckPhase
Date: Sat, 23 May 2026 18:46:19 +0000
Message-ID: <523180.c4526240477@nixpkgs.nixlore.dev>
In-Reply-To: <523180@nixpkgs.nixlore.dev>
References: <523180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523180#issuecomment-4526240477
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Claude diagnosis:
> The root cause confirmed: the amp binary is signed with Apple's hardened runtime, which macOS kills (SIGTRAP) when executed as the nix builder user without a full user session.
>
> The upstream fix is to move the install_name_tool + rcodesign steps from postPhases/postPatchelf into postInstall (still inside installPhase), so the binary is re-signed before the version check runs.
