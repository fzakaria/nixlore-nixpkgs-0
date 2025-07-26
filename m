From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbolyze: use pyproject = true, clean up
Date: Sat, 26 Jul 2025 01:48:23 +0000
Message-ID: <425835.c3120954758@nixpkgs.nixlore.dev>
In-Reply-To: <425835@nixpkgs.nixlore.dev>
References: <425835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425835#issuecomment-3120954758
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, while tests pass I am now seeing `SystemError: usvg executable not found` in a flake that uses this package. The flake sources it as follows:
```
        devShell = pkgs.mkShell {
          buildInputs = with pkgs; [
            gerbolyze
            ...
            (python3.withPackages (
              ps: with ps; [
                ...
              ]
            ))
          ];
        };
```
Running a piece of python code in this dev shell leads to this:
```
command = ['gerbolyze', 'convert', '--dilate 0.0', f'--trace-space {minimum_trace_width_process}', svg_path.as_posix(), gerber_dir_path.as_posix()]
subprocess.run(' '.join(command), shell=True, check=True)
```

@TomaSajt thoughts?
