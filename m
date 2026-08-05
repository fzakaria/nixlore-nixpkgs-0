From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: clean up failing tests in openstack packages
Date: Wed, 05 Aug 2026 15:06:30 +0000
Message-ID: <549548.rc3721702002@nixpkgs.nixlore.dev>
In-Reply-To: <549548.patch.29bec655406b@nixpkgs.nixlore.dev>
References: <549548@nixpkgs.nixlore.dev> <549548.patch.29bec655406b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549548#discussion_r3721702002
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-glanceclient/default.nix b/pkgs/development/python-modules/python-glanceclient/default.nix
> @@ -26,23 +26,11 @@ let
>  
>    disabledTests = [

```suggestion
  disabledTests = [
    "glanceclient\.tests\.unit\.test_ssl\.TestHTTPSVerifyCert\..*"
```

These tests should be disabled because they require networking.
