From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] portable generation of configuration files
Date: Thu, 12 Nov 2026 20:00:18 +0000
Message-ID: <577887.rc4555649427@nixpkgs.nixlore.dev>
In-Reply-To: <577887.rc4550938064@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev> <577887.rc4550938064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887#discussion_r4555649427
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/generated-files.nix b/pkgs/pkgs-lib/generated-files.nix

i now added new bits to address this:

- `pkgs.generatedFiles` now (aside from `toDirectory`) also offers `toEntries :: AttrsOf File -> AttrsOf Path`
- `pkgs.configFiles` now also offers `portable.entries :: attrsOf path`, a read-only attribute populated from the existing `portable.files :: attrsOf files.type`

(`linkFarm` already had `passthru.entries`, but that actually needs building the files)
