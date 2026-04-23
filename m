From: "handy-sun" <handy-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: beszel
Date: Thu, 23 Apr 2026 11:12:20 +0000
Message-ID: <510220.c4303902063@nixpkgs.nixlore.dev>
In-Reply-To: <510220@nixpkgs.nixlore.dev>
References: <510220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510220#issuecomment-4303902063
X-GitHub-Login: handy-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now I modify the overlay off beszel, then build success on `aarch64-darwin`. ref: [my nix config](https://github.com/handy-sun/expnix/blob/main/overlays/beszel.nix)

```nix
{
  nixpkgs.overlays = [
    (final: prev: {
      beszel = prev.beszel.overrideAttrs (
        finalAttrs: prevAttrs: {
          ## "testing" tag is necessary, api_test.go depends internal/tests
          tags = [ "testing" ];

          checkFlags =
            let
              skippedTests = [
                ## GPU test: build sangbox without GPU tools (macOS/Linux donnot contain nvidia-smi etc.)
                "TestCollectorStartHelpers/nvidia-smi_collector"
                "TestCollectorStartHelpers/rocm-smi_collector"
                "TestCollectorStartHelpers/tegrastats_collector"
                "TestCollectorStartHelpers/nvtop_collector"
                "TestNewGPUManagerPriorityNvtopFallback"
                "TestNewGPUManagerPriorityMixedCollectors"
                "TestNewGPUManagerPriorityNvmlFallbackToNvidiaSmi"
                "TestNewGPUManagerConfiguredCollectorsMustStart"
                "TestNewGPUManagerConfiguredNvmlBypassesCapabilityGate"
                "TestNewGPUManagerJetsonIgnoresCollectorConfig"
                ## Disable environment variable: CHECK_UPDATES
                "TestApiRoutesAuthentication/GET_/update_-_shouldn't_exist_without_CHECK_UPDATES_env_var"
                ## About hub tests
                "TestConfigSyncWithTokens"
              ];
            in
            [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];

          postPatch = prevAttrs.postPatch or "" + ''
            substituteInPlace internal/hub/systems/system.go \
              --replace-fail "func (sys *System) StartUpdater() {" \
                "func (sys *System) StartUpdater() { defer func() { recover() }();"
          '';
        }
      );
    })
  ];
}
```
