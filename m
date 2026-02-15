From: "Librist-org" <Librist-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: I can't launch XSane from Gimp
Date: Sun, 15 Feb 2026 18:59:34 +0000
Message-ID: <490786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490786
X-GitHub-Login: Librist-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using NixOS 25.11 latest update / Gnome 49 / Gimp 3.0.4 / XSane 0.999.

My scanner works with XSane.

I would like to be able to launch XSane from Gimp (_File -> Create -> XSane_...).

I installed XSane with Gimp support. Here is my method in `configuration.nix`:

```
{
...
  # add a special package for xsane with gimpSupport flag
  nixpkgs.config.packageOverrides = pkgs: {
    xsaneGimp = pkgs.xsane.override {
      gimpSupport = true;
    };
  };
  
  environment.systemPackages = with pkgs; [
  xsaneGimp
  gimp
  ];
...
}
```

Then I created a symlink by following the instructions on the [Wiki](https://wiki.nixos.org/wiki/Scanners#GIMP_support) but adapting them, i.e. GIMP 3.0 and in a subdirectory (otherwise Gimp returns the following error: "_Skipping potential plug-in '/home/user/.config/GIMP/3.0/plug-ins/xsane': plug-ins must be installed in subdirectories._"). That is:

`ln -s /run/current-system/sw/bin/xsane ~/.config/GIMP/3.0/plug-ins/xsane/xsane`

However, it still doesn't work:
```
$ gimp -idf
/home/user/.config/GIMP/3.0/plug-ins/xsane/xsane: GIMP support missing
gimp: LibGimpBase-WARNING: gimp: gimp_wire_read(): unexpected EOF
```

Could you please suggest a solution?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490786
