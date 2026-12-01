From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: unbreak packages on darwin (1/8)
Date: Tue, 01 Dec 2026 10:26:49 +0000
Message-ID: <596021.rc4752637767@nixpkgs.nixlore.dev>
In-Reply-To: <596021.patch.8e7e0657c7a1@nixpkgs.nixlore.dev>
References: <596021@nixpkgs.nixlore.dev> <596021.patch.8e7e0657c7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596021#discussion_r4752637767
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotlib-venn/default.nix b/pkgs/development/python-modules/matplotlib-venn/default.nix

```suggestion
  nativeCheckInputs = [ pytestCheckHook ];
  
  # All platforms should use Agg. Let's set it explicitly to avoid probing GUI
  # backends (leads to crashes on macOS)
  env.MPLBACKEND = "Agg";
```
