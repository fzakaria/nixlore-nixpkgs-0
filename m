From: "CodedNil" <CodedNil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ollama: Doesn't declaratively remove unused models
Date: Mon, 17 Nov 2025 14:16:21 +0000
Message-ID: <462585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462585
X-GitHub-Login: CodedNil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When using the loadModels attribute of the ollama service, it downloads all the models requested, but if you remove any models from that declared list they will not be cleaned.
I think this could easily be fixed by adding something like:
```
for model in removeModels do
  '${lib.getExe package}' rm "$model"
done
```
where it gets removeModels from using ollama list then subtracting the ones declared. But my bash abilities are not good enough to get this working, happy to make a PR for this if I can figure it out but wondering if anyone else has any ideas first?

### Steps to reproduce

Install ollama using services.ollama, specify models to download, then update the config removing one of those models, the files will remain on disk

### Expected behaviour

I'd expect it to be a declarative configuration of models to be loaded.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251116.50a96ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/qjg5hnnkydk3mri5k6rydhj08x9s7xya-source`

### Notify maintainers

@onny @abysssol 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/462585
