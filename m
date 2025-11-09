From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cockpit-{files,machines,podman}: init packages
Date: Sun, 09 Nov 2025 13:11:30 +0000
Message-ID: <447043.c3508296824@nixpkgs.nixlore.dev>
In-Reply-To: <447043@nixpkgs.nixlore.dev>
References: <447043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447043#issuecomment-3508296824
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not yet, the `python.spawn` seems to fail with "No such file or directory", not sure why. From the error it looks like it's interpreting the script as a file maybe, for some reason? (The `#!/usr/bin/python3` shebang should have no significance because the script is passed to a Python executable on the command line)

Same issue here, tho i found a working solution, maybe it's not the best one but a working one
```nix
# cockpit-machine.nix
let
  python_with_gio = (
    python3.withPackages (
      ps: with ps; [
        pygobject3
      ]
    )
  );
in
{
  # .... 
  postPatch = ''
    # old content of postPatch
    
    substituteInPlace pkg/lib/python.ts \
      --replace-fail "/usr/libexec/platform-python" "${python_with_gio.interpreter}"
  '';

  postInstall = ''
    substituteInPlace $out/share/cockpit/machines/index.js \
       --replace-fail 'var pyinvoke = [' \
       'var pyinvoke = ["env",
         "GI_TYPELIB_PATH=${libosinfo}/lib/girepository-1.0:${glib.out}/lib/girepository-1.0",
         "XDG_DATA_DIRS=${libosinfo}/share:${osinfo-db}/share",
       '
  '';
  # ...
}
 ```
  @andre4ik3 let me know if you want me to submit a git diff you can apply or a pr on your branch

https://github.com/user-attachments/assets/b9d15890-b402-425d-a71d-686ba4c13603
