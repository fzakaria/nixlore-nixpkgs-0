From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD: FreeCAD 1.0.2 crashes when opening any file dialog
Date: Sun, 05 Apr 2026 17:36:08 +0000
Message-ID: <467783.c4189244990@nixpkgs.nixlore.dev>
In-Reply-To: <467783@nixpkgs.nixlore.dev>
References: <467783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467783#issuecomment-4189244990
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hubslade Thanks! This works for me,
but only via Fish shell which I also configure through Home Manager.
Gnome & Bash needed 
```nix
{
  environment.sessionVariables = {
    # Make GTK3 file-chooser settings discoverable
    # per https://github.com/NixOS/nixpkgs/issues/467783#issuecomment-3648708206
    GSETTINGS_SCHEMA_DIR ="${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}/glib-2.0/schemas";
  };
}
```
in `configuration.nix`, rebuild switch, and then log out and in again to work.
