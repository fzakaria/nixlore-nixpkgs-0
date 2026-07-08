From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-06-27
Date: Wed, 08 Jul 2026 15:02:33 +0000
Message-ID: <535855.c4916185368@nixpkgs.nixlore.dev>
In-Reply-To: <535855@nixpkgs.nixlore.dev>
References: <535855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535855#issuecomment-4916185368
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Hi!
I have no darwin in my config https://github.com/spiage/nixos-config/blob/e7d7647b508f98d6dd7c90d9d5d2fc6390c81c8f/profiles/common.nix#L149
But:
```
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/4b0ffe1c0594f5c013bf9ea8c28ab7097867ede6?narHash=sha256-SRPLH2qHAXcaX5jnKByTRMFxUYSfVhafQucTq/SinEo%3D' (2026-07-08)
  → 'github:NixOS/nixpkgs/1e94a0307f544377e2f2332daa7fca2833a1adc3?narHash=sha256-XlBnTlStrtaOcHyvMRrbRLEkTeMAcxrtor3gTDVJDHo%3D' (2026-07-08)
debug: nixos_rebuild.process: calling run with args=['nix-instantiate', '--find-file', 'nixos-system'], kwargs={'capture_output': True}, env=None, append_local_env=None
debug: nixos_rebuild.process: captured output with stdout='', stderr="error: file 'nixos-system' was not found in the Nix search path (add it using $NIX_PATH or -I)\n"
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '.#nixosConfigurations."a7".config.system.build.toplevel', '-v', '--max-jobs', '32', '--keep-going', '--keep-failed'], kwargs={'stdout': -1}, env=None, append_local_env=None
warning: Git tree '/home/spiage/repos/spiage/nixos-config' is dirty
error:
       … while calling the 'seq' builtin
         at «github:NixOS/nixpkgs/1e94a0307f544377e2f2332daa7fca2833a1adc3?narHash=sha256-XlBnTlStrtaOcHyvMRrbRLEkTeMAcxrtor3gTDVJDHo%3D»/lib/modules.nix:401:18:
          400|         options = checked options;
          401|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          402|         _module = checked (config._module);

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/1e94a0307f544377e2f2332daa7fca2833a1adc3?narHash=sha256-XlBnTlStrtaOcHyvMRrbRLEkTeMAcxrtor3gTDVJDHo%3D»/lib/modules.nix:304:9:
          303|       checkUnmatched =
          304|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [ ] then
             |         ^
          305|           let

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Nixpkgs 26.11 has dropped support for x86_64-darwin.

       The 26.05 stable branch still supports x86_64-darwin, and will
       receive security fixes until the end of 2026. If you use channels,
       you can switch to 26.05 as follows:

           $ sudo nix-channel --add https://nixos.org/channels/nixpkgs-26.05-darwin nixpkgs
           $ sudo nix-channel --update

       If this doesn’t work, you may need to run:

           # Lack of sudo is deliberate:
           $ nix-channel --remove nixpkgs

       If you use flakes, switch your flake input:

           inputs.nixpkgs = {
             url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";
           };

       See the release notes for more information and alternatives:

         https://nixos.org/manual/nixpkgs/unstable/release-notes#x86_64-darwin-26.11
```
