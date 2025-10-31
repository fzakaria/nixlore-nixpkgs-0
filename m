From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.onnxruntime: add OpenVINO support
Date: Fri, 31 Oct 2025 16:02:14 +0000
Message-ID: <457288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457288
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like for OpenVINO support to be added to onnxruntime. I have been trying to set up immich on my server that has an Intel accelerator and was finding that no hardware acceleration was happening. Turns out `onnxruntime` does not dynamically find the available providers, e.g. with
```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = with pkgs; [
    openvino
  ];
  nativeBuildInputs = [
    (pkgs.python3.withPackages (p: with p; [
      onnxruntime
      openvino
    ]))
  ];
  shellHook = ''
    export LD_LIBRARY_PATH="${pkgs.openvino.out}/runtime/lib/intel64:$LD_LIBRARY_PATH"
    export NIX_LD_RUN_PATH="${pkgs.openvino.out}/runtime/lib/intel64:$NIX_LD_RUN_PATH"
    echo "Run: python -c 'import openvino; import onnxruntime; print(onnxruntime.get_available_providers())'"
  '';
}
```
it still only reports CPU executor to be available (and as per strace, no attempts to look for openvino runtime is actually made.)

Related: https://github.com/NixOS/nixpkgs/issues/436498

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457288
