From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] beads: 0.42.0 -> 0.49.0
Date: Wed, 25 Feb 2026 22:08:14 +0000
Message-ID: <483469.c3962384406@nixpkgs.nixlore.dev>
In-Reply-To: <483469@nixpkgs.nixlore.dev>
References: <483469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483469#issuecomment-3962384406
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @arunoruto [beads 0.56.1](https://github.com/steveyegge/beads/releases) has been released since the creation of this PR, mind updating?

I had some health problems in the past weeks, so I kinda forgot about this PR.
I tried to upgrade it, and it seems like beads made an overhaul of how it manages things.
A new thing is the `dolt` database being used and a prerequisite for the tests to run.
I am trying to figure out a way on how to setup dolt for the tests to pass, but if that doesn't do the trick, we will need to disable the `checkPhase`...

**EDIT**

Current state of changes with a few tests not passing
```nix
{
  lib,
  stdenv,
  buildGoModule,
  fetchFromGitHub,
  nix-update-script,
  gitMinimal,
  installShellFiles,
  versionCheckHook,
  writableTmpDirAsHomeHook,
  dolt,
  icu,
}:

buildGoModule (finalAttrs: {
  pname = "beads";
  version = "0.56.1";

  src = fetchFromGitHub {
    owner = "steveyegge";
    repo = "beads";
    tag = "v${finalAttrs.version}";
    hash = "sha256-hp+mKVCSzxxxUtOqspXuTbOJpeC8K9+UmmXSDr5Xa0k=";
  };

  vendorHash = "sha256-DlEnIVNLHWetwQxTmUNOAuDbHGZ9mmLdITwDdviphPs=";

  subPackages = [ "cmd/bd" ];

  ldflags = [
    "-s"
    "-w"
  ];

  nativeBuildInputs = [ installShellFiles ];

  buildInputs = [ icu ];

  nativeCheckInputs = [
    dolt
    gitMinimal
    writableTmpDirAsHomeHook
  ];

  checkFlags = [
    # "-p=1"
    # "-parallel=1"
    "-v"
  ];
  # checkFlags =
  #   let
  #     skippedTests = [
  #       "TestConfigCommands"
  #       "TestConfigNamespaces"
  #       "TestValidateSyncConfig"
  #       "TestCheckDatabaseVersion"
  #       "TestCheckDatabaseVersionJSONLMode"
  #       "TestCheckDatabaseVersionFreshClone"
  #     ];
  #   in
  #   [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];

  preCheck = ''
    # Put the newly built 'bd' binary into the PATH
    export PATH="$GOPATH/bin:$PATH"

    # 1. Initialize a dummy git repository
    git config --global user.email "nix-builder@example.com"
    git config --global user.name "Nix Builder"
    git config --global init.defaultBranch main
    git init
    git commit --allow-empty -m "Initial commit"

    # 2. Configure Dolt
    dolt config --global --add user.email "nix-builder@example.com"
    dolt config --global --add user.name "Nix Builder"

    # 3. Create the underlying database repository
    mkdir -p tmp-db/beads
    pushd tmp-db/beads
    dolt init
    popd

    # 4. Start the Dolt server IN THE BACKGROUND first
    echo "Starting Dolt server on port 3307..."
    pushd tmp-db
    dolt sql-server --host 127.0.0.1 --port 3307 &
    DOLT_PID=$!
    popd

    # 5. Wait for the database to become ready
    echo "Waiting for Dolt server to accept connections..."
    for i in {1..15}; do
      if 2>/dev/null >/dev/tcp/127.0.0.1/3307; then
        echo "Dolt server is up and running!"
        break
      fi
      sleep 1
    done

    # 6. NOW initialize the workspace (it will connect to the running server)
    echo "Initializing beads workspace..."
    bd init
  '';

  postCheck = ''
    echo "Stopping Dolt server..."
    kill $DOLT_PID || true
  '';

  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd bd \
      --bash <($out/bin/bd completion bash) \
      --fish <($out/bin/bd completion fish) \
      --zsh <($out/bin/bd completion zsh)
  '';

  nativeInstallCheckInputs = [
    versionCheckHook
    writableTmpDirAsHomeHook
  ];
  versionCheckProgramArg = "version";
  doInstallCheck = true;

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Lightweight memory system for AI coding agents with graph-based issue tracking";
    homepage = "https://github.com/steveyegge/beads";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ kedry ];
    mainProgram = "bd";
  };
})
```
Tests not passing:
```
beads> --- FAIL: TestValidateSyncConfig (0.00s)
beads>     --- FAIL: TestValidateSyncConfig/valid_empty_config (0.00s)
beads> --- FAIL: TestCheckDatabaseVersionJSONLMode (0.00s)
beads> --- FAIL: TestCheckDatabaseVersionFreshClone (0.00s)
beads> --- FAIL: TestValidateCheck_DetectsDuplicates (0.23s)
beads> --- FAIL: TestValidateCheck_DetectsOrphanedDeps (0.21s)
beads> --- FAIL: TestValidateCheck_DetectsTestPollution (0.24s)
beads> --- FAIL: TestValidateCheck_FixOrphanedDeps (0.20s)
beads> --- FAIL: TestOutputContextFunction (0.02s)
beads>     --- FAIL: TestOutputContextFunction/CLI_Normal_(non-ephemeral) (0.01s)
beads>     --- FAIL: TestOutputContextFunction/CLI_Normal_(ephemeral) (0.00s)
beads>     --- FAIL: TestOutputContextFunction/CLI_Stealth (0.00s)
beads>     --- FAIL: TestOutputContextFunction/CLI_Local-only_(no_git_remote) (0.00s)
beads>     --- FAIL: TestOutputContextFunction/CLI_Local-only_overrides_ephemeral (0.00s)
beads>     --- FAIL: TestOutputContextFunction/CLI_Stealth_overrides_local-only (0.00s)
beads>     --- FAIL: TestOutputContextFunction/MCP_Normal_(non-ephemeral) (0.00s)
beads>     --- FAIL: TestOutputContextFunction/MCP_Normal_(ephemeral) (0.00s)
beads>     --- FAIL: TestOutputContextFunction/MCP_Stealth (0.00s)
beads>     --- FAIL: TestOutputContextFunction/MCP_Local-only_(no_git_remote) (0.00s)
beads>     --- FAIL: TestOutputContextFunction/MCP_Local-only_overrides_ephemeral (0.00s)
beads>     --- FAIL: TestOutputContextFunction/MCP_Stealth_overrides_local-only (0.00s)
beads> --- FAIL: TestIssueContentSize (0.00s)
beads>     --- FAIL: TestIssueContentSize/only_description (0.00s)
beads> FAIL
beads> FAIL     github.com/steveyegge/beads/cmd/bd      50.441s
beads> FAIL
```
