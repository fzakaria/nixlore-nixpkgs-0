From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cups-pdf: funny module system eval error
Date: Sat, 30 Aug 2025 09:52:45 +0000
Message-ID: <438459.c3239158059@nixpkgs.nixlore.dev>
In-Reply-To: <438459@nixpkgs.nixlore.dev>
References: <438459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438459#issuecomment-3239158059
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record: The problem can be reproduced (without flakes) with `nixosTests.cups-pdf` after applying this diff:

```diff
diff --git i/nixos/tests/cups-pdf.nix w/nixos/tests/cups-pdf.nix
index 00623b14a9db..64a1b4fd1c22 100644
--- i/nixos/tests/cups-pdf.nix
+++ w/nixos/tests/cups-pdf.nix
@@ -10,7 +10,7 @@
       fonts.packages = [ pkgs.dejavu_fonts ]; # yields more OCR-able pdf
       services.printing.cups-pdf.enable = true;
       services.printing.cups-pdf.instances = {
-        opt = { };
+        opt.settings.UserUMask = "0033";
         noopt.installPrinter = false;
       };
       hardware.printers.ensurePrinters = [
```
