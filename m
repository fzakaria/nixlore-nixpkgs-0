From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-organ: init at 1.0.7
Date: Thu, 21 May 2026 14:19:09 +0000
Message-ID: <461829.rc3281869246@nixpkgs.nixlore.dev>
In-Reply-To: <461829.patch.a316a9ddc7c6@nixpkgs.nixlore.dev>
References: <461829@nixpkgs.nixlore.dev> <461829.patch.a316a9ddc7c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461829#discussion_r3281869246
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-organ/package.nix b/pkgs/by-name/so/socalabs-organ/package.nix

First of all the package is licensed under gpl3 not bsd3, but also:

The package vendors and links several submodules into the final binaries, so it seems appropriate to include their licenses in `meta.license`.

If VST2 support is enabled later, plugin_sdk would also become relevant here and would need to be accounted for separately as unfree.

```suggestion
    license = with lib.licenses [
      gpl3Only
      mit # clap-juce-extensions
      bsd3 # gin
      agpl3Only # juce
    ];
```
