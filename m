From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Sat, 20 Jun 2026 13:59:01 +0000
Message-ID: <514056.rc3446544275@nixpkgs.nixlore.dev>
In-Reply-To: <514056.patch.df1af8eb905c@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev> <514056.patch.df1af8eb905c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#discussion_r3446544275
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
> @@ -21,7 +21,7 @@
>  
>  buildPythonPackage rec {
>    pname = "gst-python";
> -  version = "1.26.11";
> +  version = "1.28.4";

This one fails:
```
gst-python> ======================================================================
gst-python> ERROR: testLoad (test_plugin.TestPlugin.testLoad)
gst-python> ----------------------------------------------------------------------
gst-python> Traceback (most recent call last):
gst-python>   File "/build/gst-python-1.28.4/testsuite/test_plugin.py", line 34, in testLoad
gst-python>     p = Gst.parse_launch("fakesrc ! test_identity_py name=id ! fakesink")
gst-python> gi.repository.GLib.GError: gst_parse_error: could not link fakesrc0 to id (3)
gst-python>
gst-python> ----------------------------------------------------------------------
gst-python> Ran 1 test in 0.912s
gst-python>
gst-python> FAILED (errors=1)
```
You could disable the broken test, or investigate, not sure what is best here.
