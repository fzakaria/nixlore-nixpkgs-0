From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tdarr: add missing options, fix major propagation bug
Date: Mon, 06 Apr 2026 09:57:46 +0000
Message-ID: <506201.c4191522062@nixpkgs.nixlore.dev>
In-Reply-To: <506201@nixpkgs.nixlore.dev>
References: <506201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506201#issuecomment-4191522062
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried it and observed 2 things:

1. I have this error during build:
    ```log
    warning: the following units failed: tdarr-node-config-test.service
        ● tdarr-node-config-test.service - Apply Tdarr node config via API - test
            Loaded: loaded (/etc/systemd/system/tdarr-node-config-test.service; enabled; preset: ignored)
            Active: activating (auto-restart) (Result: exit-code) since Mon 2026-04-06 11:51:37 CEST; 275ms ago
        Invocation: a7cf7ab1c7e64516b7249026e932cf43
            Process: 35194 ExecStart=/nix/store/zr0bm0biirik53divqamrcvi63aa4n3l-unit-script-tdarr-node-config-test-start/bin/tdarr-node-config-test-start (code=exited, status=127)
        Main PID: 35194 (code=exited, status=127)
                IP: 0B in, 0B out
                IO: 0B read, 0B written
        Mem peak: 1.9M
                CPU: 8ms
    ```

and after I looked in detail: `/nix/store/6q8l3cfg3i0gq9kwb1q59hfyv4my2s5x-unit-script-tdarr-node-config-test-start/bin/tdarr-node-config-test-start: line 11: /nix/store/xjazgaq1nzvckaza7rmjixwn1l0k8y01-unit-script-tdarr-node-config-test-start/bin/tdarr-node-config-test-start: line 11: /nix/store/xjazgaq1nzvckaza7rmjixwn1l0k8y01-tdarr-node-2.60.01/bin/tdarr-apply-node-db-config: Datei oder Verzeichnis nicht gefunden`
2. The `pathTranslators` doesn't change (I assume due to the error from 1.)
