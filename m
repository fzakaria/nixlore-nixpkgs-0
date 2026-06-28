From: "sleiner" <sleiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: helm-secrets: CLI fails to launch
Date: Sun, 28 Jun 2026 09:13:10 +0000
Message-ID: <536239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536239
X-GitHub-Login: sleiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Although the [helm-secrets](https://github.com/jkroepke/helm-secrets) plugin is installed, `helm secrets` cannot be called.

### Steps to reproduce

1. Start from a clean environment, containing the `kubernetes-helm` and `kubernetes-helmPlugins.helm-secrets` packages, e.g. like this:
    ```console
    $ nix-shell -p kubernetes-helm -p kubernetes-helmPlugins.helm-secrets
    ```
    Ensure that the outer environment does not inject any plugins into your reproduction environment, e.g. via `HELM_PLUGINS`.
2. Inside the reproduction environment, run `helm secrets`:
    ```$console
    [nix-shell:~]$ helm secrets --version
    Error: unknown command "secrets" for "helm"
    Run 'helm --help' for usage.
    ```

### Expected behaviour

```$console
[nix-shell:~]$ helm secrets --version
4.7.6
```

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

While introducing support for Helm v4, helm-secrets has [split up into multiple plugins](https://github.com/jkroepke/helm-secrets/wiki/Installation#helm-4), with the the v4-compatible manifest residing at [`plugins/helm-secrets-cli/plugin.yaml`](https://github.com/jkroepke/helm-secrets/blob/main/plugins/helm-secrets-cli/plugin.yaml) in the source repo, while the [manifest in the root directory](https://github.com/jkroepke/helm-secrets/blob/main/plugin.yaml) is compatible to Helm v3, not v4.

I fixed this locally like this:

```diff
--- helm-secrets.nix
+++ helm-secrets.nix
@@ -40,8 +40,8 @@
     runHook preInstall

     install -dm755 $out/helm-secrets $out/helm-secrets/scripts
-    install -m644 -Dt $out/helm-secrets plugin.yaml
-    cp -r scripts/* $out/helm-secrets/scripts
+    install -m644 -Dt $out/helm-secrets plugins/helm-secrets-cli/plugin.yaml
+    cp -r plugins/helm-secrets-cli/scripts/* $out/helm-secrets/scripts
     wrapProgram $out/helm-secrets/scripts/run.sh \
         --prefix PATH : ${
           lib.makeBinPath [
```

This does only restore the CLI though, getter and post-renderer do not become available through this.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/nij2cl3g9h5rzvm3iq2kcnajvkxpwc1h-nixpkgs/nixpkgs`

### Notify maintainers

@yurrriq

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/536239
