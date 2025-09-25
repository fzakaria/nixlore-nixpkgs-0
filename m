From: "dthelegend" <dthelegend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenRGB: RC Version 1.0rc2 fails to build due to new Systemd file installation
Date: Thu, 25 Sep 2025 11:04:37 +0000
Message-ID: <446002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446002
X-GitHub-Login: dthelegend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

OpenRGB Release Candidate 1.0rc2 adds a systemd file install directly in the install step, breaking nix builds. I would expect 1.0+ release builds to do the same, so rather get ahead of it.

### Steps to reproduce

You can reproduce this by overriding the OpenRGB package with the latest RC build.

```nix
  services.hardware.openrgb = {
     package = pkgs.openrgb.overrideAttrs (old: {
       src = pkgs.fetchFromGitLab {
         owner = "CalcProgrammer1";
	 repo="OpenRGB";
	 rev = "release_candidate_1.0rc2";
	 sha256 = "";
       };
    });
  };
```

### Expected behaviour

The package should build and install without intervention.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

The patch below fixes the build issues, and I've attached a snippet of my nix configuration that correctly builds the latest RC version of OpenRGB if that helps update the package. It might need a conditional override for versions greater than 0.9.

```diff
diff --git a/OpenRGB.pro b/OpenRGB.pro
index df7082b6..0022e5fa 100644
--- a/OpenRGB.pro
+++ b/OpenRGB.pro
@@ -588,9 +588,9 @@ contains(QMAKE_PLATFORM, linux) {
     icon.files+=qt/org.openrgb.OpenRGB.png
     metainfo.path=$$PREFIX/share/metainfo/
     metainfo.files+=qt/org.openrgb.OpenRGB.metainfo.xml
-    systemd_service.path=/etc/systemd/system
-    systemd_service.files+=qt/openrgb.service
-    INSTALLS += target desktop icon metainfo udev_rules systemd_service
+    # systemd_service.path=/etc/systemd/system
+    # systemd_service.files+=qt/openrgb.service
+    INSTALLS += target desktop icon metainfo udev_rules # systemd_service
 }
 
 #-----------------------------------------------------------------------------------------------#
```

```nix
  hardware.i2c.enable = true;
  services.hardware.openrgb = {
     package = pkgs.openrgb.overrideAttrs (old: {
       src = pkgs.fetchFromGitLab {
         owner = "CalcProgrammer1";
	 repo="OpenRGB";
	 rev = "release_candidate_1.0rc2";
	 sha256 = "";
       };
       patches = [
         ./remove_systemd_service.patch
       ];
       postPatch = ''
         patchShebangs scripts/build-udev-rules.sh
         substituteInPlace scripts/build-udev-rules.sh \
          --replace-fail /usr/bin/env "${pkgs.coreutils}/bin/env"
       '';
       version = "1.0rc2";
     });
     enable = true;
     motherboard = "amd";
  };
  systemd.services.openrgb = lib.mkDefault {
    wantedBy = [ "multi-user.target" ];
    after = [ "network.target" "lm_sensors.service" ];
    description = "OpenRGB SDK Server";
    serviceConfig = {
      RemainAfterExit="yes";
      ExecStart=''${pkgs.openrgb}/bin/openrgb --server'';
      Restart="always";
    };
  };
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.8-xanmod1, NixOS, 25.11 (Xantusia), 25.11pre866872.2cd3cac16691`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/1yss9hqyf3fg0kz0cs0ipyp4fpcdp3yw-nixos/nixos`

### Notify maintainers

@JohnRTitor 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/446002
