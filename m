From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: task-master-ai: 0.26.0 build fails with NPM errors
Date: Mon, 15 Sep 2025 15:47:35 +0000
Message-ID: <443193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443193
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I am attempting to upgrade `task-master-ai` to version 0.26.0, but am running into NPM build errors. It fails due to two, new problems it looks like.

### Steps to reproduce

Attempt to build this updated expression:

```
task-master-ai = with self; buildNpmPackage (finalAttrs: {
  pname = "task-master-ai";
  version = "0.26.0";

  src = fetchFromGitHub {
    owner = "eyaltoledano";
    repo = "claude-task-master";
    tag = "task-master-ai@${finalAttrs.version}";
    hash = "sha256-eQEV8TMJsq3oUqgTKlmIrBEjtHphTt2gH22kCkrTeqY=";
  };

  npmDepsHash = "sha256-sxz5xAJDtgYKVCjBtW2H6y0dAPbXJNnIPIu5RSzrhuY=";

  dontNpmBuild = true;
  # makeCacheWritable = true;

  npmFlags = [
    "--ignore-scripts"
    # "--legacy-peer-deps"
  ];

  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ nodejs ]}" ];

  passthru.updateScript = nix-update-script { };

  postInstall = ''
    mkdir -p $out/lib/node_modules/task-master-ai/apps
    cp -r apps/extension $out/lib/node_modules/task-master-ai/apps/extension
    cp -r apps/docs $out/lib/node_modules/task-master-ai/apps/docs
  '';

  env = {
    PUPPETEER_SKIP_DOWNLOAD = 1;
  };

  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;
  versionCheckProgram = "${placeholder "out"}/bin/task-master";
  versionCheckProgramArg = "--version";

  meta = with lib; {
    description = "Node.js agentic AI workflow orchestrator";
    homepage = "https://task-master.dev";
    changelog = "https://github.com/eyaltoledano/claude-task-master/blob/${finalAttrs.src.tag}/CHANGELOG.md";
    license = licenses.mit;
    mainProgram = "task-master-ai";
    maintainers = [ maintainers.repparw ];
    platforms = platforms.all;
  };
});
```

### Expected behaviour

I expected it to build and be usable.

### Screenshots

_No response_

### Relevant log output

```console
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/8qx78i907p4072qlcl09dyjvdpiwqjm7-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing npmConfigHook
Configuring npm
Validating consistency between /private/tmp/nix-build-task-master-ai-0.26.0.drv-0/source/package-lock.json and /nix/store/hwln07r9xx2v4lh12n9bir9a8lx0ydp9-task-master-ai-0.26.0-npm-deps/package-lock.json
Making cache writable
Setting npm_config_cache to /private/tmp/nix-build-task-master-ai-0.26.0.drv-0/cache
Installing dependencies
[1mnpm[22m [31merror[39m [94mcode[39m ENOTCACHED
[1mnpm[22m [31merror[39m request to https://registry.npmjs.org/universalify failed: cache mode is 'only-if-cached' but no cached response is available.
[1mnpm[22m [31merror[39m A complete log of this run can be found in: /private/tmp/nix-build-task-master-ai-0.26.0.drv-0/cache/_logs/2025-09-15T15_43_28_848Z-debug-0.log

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ "--legacy-peer-deps" ]`
```

### Additional context

I've tried the suggestions in the build output, but neither help, nor do both help.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/hygg39gpg2sm433smv0j49xz8x62sfln-source`


### Notify maintainers

@repparw 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443193
