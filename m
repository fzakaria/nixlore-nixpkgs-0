From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome: fails to build projects based on `esp-idf` framework due to platformio
Date: Sun, 14 Sep 2025 18:58:36 +0000
Message-ID: <442676.c3289787952@nixpkgs.nixlore.dev>
In-Reply-To: <442676@nixpkgs.nixlore.dev>
References: <442676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442676#issuecomment-3289787952
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got using esphome from stable :
```
INFO ESPHome 2025.4.2
INFO Reading configuration /var/lib/esphome/portail.yaml...
INFO Generating C++ source...
Traceback (most recent call last):
  File "/nix/store/b7b3avn6a9wq5l5n1bn1zrqcil3my0j8-esphome-2025.4.2/bin/.esphome-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/b7b3avn6a9wq5l5n1bn1zrqcil3my0j8-esphome-2025.4.2/lib/python3.12/site-packages/esphome/__main__.py", line 1081, in main
    return run_esphome(sys.argv)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/b7b3avn6a9wq5l5n1bn1zrqcil3my0j8-esphome-2025.4.2/lib/python3.12/site-packages/esphome/__main__.py", line 1068, in run_esphome
    rc = POST_CONFIG_ACTIONS[args.command](args, config)
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/b7b3avn6a9wq5l5n1bn1zrqcil3my0j8-esphome-2025.4.2/lib/python3.12/site-packages/esphome/__main__.py", line 462, in command_compile
    exit_code = write_cpp(config)
                ^^^^^^^^^^^^^^^^^
  File "/nix/store/b7b3avn6a9wq5l5n1bn1zrqcil3my0j8-esphome-2025.4.2/lib/python3.12/site-packages/esphome/__main__.py", line 214, in write_cpp
    return write_cpp_file()
           ^^^^^^^^^^^^^^^^
  File "/nix/store/b7b3avn6a9wq5l5n1bn1zrqcil3my0j8-esphome-2025.4.2/lib/python3.12/site-packages/esphome/__main__.py", line 232, in write_cpp_file
    writer.write_cpp(code_s)
  File "/nix/store/b7b3avn6a9wq5l5n1bn1zrqcil3my0j8-esphome-2025.4.2/lib/python3.12/site-packages/esphome/writer.py", line 339, in write_cpp
    copy_src_tree()
  File "/nix/store/b7b3avn6a9wq5l5n1bn1zrqcil3my0j8-esphome-2025.4.2/lib/python3.12/site-packages/esphome/writer.py", line 305, in copy_src_tree
    copy_files()
  File "/nix/store/b7b3avn6a9wq5l5n1bn1zrqcil3my0j8-esphome-2025.4.2/lib/python3.12/site-packages/esphome/components/esp32/__init__.py", line 812, in copy_files
    repo_dir, _ = git.clone_or_update(
                  ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/b7b3avn6a9wq5l5n1bn1zrqcil3my0j8-esphome-2025.4.2/lib/python3.12/site-packages/esphome/git.py", line 92, in clone_or_update
    old_sha = run_git_command(["git", "rev-parse", "HEAD"], str(repo_dir))
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/b7b3avn6a9wq5l5n1bn1zrqcil3my0j8-esphome-2025.4.2/lib/python3.12/site-packages/esphome/git.py", line 32, in run_git_command
    raise cv.Invalid(err_str)
voluptuous.error.Invalid: fatal : argument 'HEAD' ambigu : révision inconnue ou chemin inexistant.
Utilisez '--' pour séparer les chemins des révisions, comme ceci :
'git <commande> [<révision>...] -- [<chemin>...]'
