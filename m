From: "luke10050" <luke10050@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_synology-drive-client_3.5.1_=E2=86=92_4.0.1?=
Date: Thu, 01 Jan 2026 13:12:01 +0000
Message-ID: <470138.c3703678713@nixpkgs.nixlore.dev>
In-Reply-To: <470138@nixpkgs.nixlore.dev>
References: <470138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470138#issuecomment-3703678713
X-GitHub-Login: luke10050
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got it working by doing the following but i'm honestly not sure if qt5webengine is still in there and just using the version provided with the package rather than from the nixos store by telling autopatchelf to ignore the missing dependancies. thought I'd add it here just in case anyone was looking for a quick hack to get drive working again in the meantime.

let
  synology-drive-client = pkgs.synology-drive-client.overrideAttrs (oldAttrs: rec {
    inherit (oldAttrs) pname;
    version = "4.0.1-17885";
    autoPatchelfIgnoreMissingDeps = [ "*" ];
    src = pkgs.fetchurl {
      url = "https://global.synologydownload.com/download/Utility/SynologyDriveClient/4.0.1-17885/Ubuntu/Installer/synology-drive-client-17885.x86_64.deb";
      sha256 = "sha256-DMHqh8o0RknWTycANSbMpJj133/MZ8uZ18ytDZVaKMg=";
    };
  });
in {
  environment.defaultPackages = with pkgs; [
    synology-drive-client
  ];
}


Edit: is it possible that because qt5 is specified as a dependency during the build process that its pulling every qt5 library into the build process including qt5webengine even if the package does not rely on it? I cant seem to see any libraries that look like they are from qt5webengine in the .deb file. i might try building the package with either qt6 and qt5compat as dependencies or a reduced subset of qt5 libraries as the nixos documentation appears to indicate that you can do that.

Don't shoot me I'm relatively new to nix!
