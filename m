From: "equaeghe" <equaeghe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eid-mw: Belgian eID Firefox extension can't find/configure the PKCS#11 module (manifests not on a searched path)
Date: Sun, 25 Oct 2026 11:04:56 +0000
Message-ID: <578743.c6396840102@nixpkgs.nixlore.dev>
In-Reply-To: <578743@nixpkgs.nixlore.dev>
References: <578743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578743#issuecomment-6396840102
X-GitHub-Login: equaeghe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After filing this bug, I was reading the Readme for eid-mw and realized the addon is actually not needed for Firefox if one gets the security device installed otherwise. So on NixOS the policy addition I used is actually enough:
```
  programs.firefox = {
    enable = true;
    …
    policies = {
      SecurityDevices."Belgium eID" = "${pkgs.eid-mw}/lib/pkcs11/beidpkcs11.so";
    };
  };
```
This is what I'm going to use, as for NixOS users is simpler than downloading the addon.

This does not invalidate my bug report, I think, but it can make it essentially very low priority.
