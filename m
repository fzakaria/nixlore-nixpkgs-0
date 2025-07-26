From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tuist: `tuist init` gets stuck on 'Creating generated project'
Date: Sat, 26 Jul 2025 13:40:14 +0000
Message-ID: <428605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428605
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`tuist init` gets stuck on 'Creating generated project', and the process never completes.

### Steps to reproduce

1. Run `tuist init`
2. Enter any project name
3. Select `iOS` for platform
4. `Creating generated project` never completes

### Expected behaviour

Successfully generate the project

### Screenshots

_No response_

### Relevant log output

```console
2025-07-26T21:41:51+1000 debug dev.tuist.cli : Prompting for 'How would you like to start with Tuist?' with options: Create a generated project, Integrate the Xcode project or Swift Package
2025-07-26T21:41:52+1000 debug dev.tuist.cli : Option 'Create a generated project selected for the question 'How would you like to start with Tuist?'
2025-07-26T21:41:53+1000 debug dev.tuist.cli : Prompted 'How would you like to name the project?'
2025-07-26T21:41:53+1000 debug dev.tuist.cli : Responded test to prompt 'How would you like to name the project?'
2025-07-26T21:41:53+1000 debug dev.tuist.cli : Prompting for 'Which platform would you like to generate code for?' with options: iOS, macOS, tvOS, watchOS
2025-07-26T21:41:54+1000 debug dev.tuist.cli : Option 'iOS selected for the question 'Which platform would you like to generate code for?'
2025-07-26T21:41:54+1000 debug dev.tuist.cli : Running asynchronous task: Creating generated project
2025-07-26T21:41:54+1000 debug dev.tuist.cli : /usr/bin/xcrun swift -suppress-warnings -I /nix/store/g96w55n8fm2m6l5af8iwkds60cs5cpki-tuist-4.55.9/opt/tuist -L /nix/store/g96w55n8fm2m6l5af8iwkds60cs5cpki-tuist-4.55.9/opt/tuist -F /nix/store/g96w55n8fm2m6l5af8iwkds60cs5cpki-tuist-4.55.9/opt/tuist -lProjectDescription -framework ProjectDescription /nix/store/g96w55n8fm2m6l5af8iwkds60cs5cpki-tuist-4.55.9/opt/tuist/Templates/default/default.swift --tuist-dump
2025-07-26T21:41:54+1000 debug dev.tuist.cli : TUIST_MANIFEST_START
{"attributes":[{"required":{"_0":"name"}},{"optional":{"default":{"string":{"_0":"iOS"}},"_0":"platform"}}],"items":[{"contents":{"file":{"_0":{"type":"relativeToManifest","pathString":"AppProject.stencil"}}},"path":".\/Project.swift"},{"contents":{"file":{"_0":{"pathString":"Package.stencil","type":"relativeToManifest"}}},"path":".\/Tuist\/Package.swift"},{"contents":{"file":{"_0":{"type":"relativeToManifest","pathString":"Tuist.stencil"}}},"path":".\/Tuist.swift"},{"contents":{"file":{"_0":{"pathString":"app.stencil","type":"relativeToManifest"}}},"path":".\/{{ name }}\/Sources\/{{ class_name }}App.swift"},{"contents":{"file":{"_0":{"pathString":"ContentView.stencil","type":"relativeToManifest"}}},"path":".\/{{ name }}\/Sources\/ContentView.swift"},{"contents":{"directory":{"_0":{"type":"relativeToManifest","pathString":"{{ platform }}\/Assets.xcassets"}}},"path":".\/{{ name }}\/Resources"},{"contents":{"directory":{"_0":{"type":"relativeToManifest","pathString":"Preview Content"}}},"path":".\/{{ name }}\/Resources"},{"contents":{"file":{"_0":{"pathString":"AppTests.stencil","type":"relativeToManifest"}}},"path":".\/{{ name }}\/Tests\/{{ class_name }}Tests.swift"},{"contents":{"file":{"_0":{"type":"relativeToManifest","pathString":"Gitignore.stencil"}}},"path":".gitignore"}],"description":"Default template"}
TUIST_MANIFEST_END
```

### Additional context

Build from Homebrew and Mise doesn't suffer from this issue.

```
> mise x tuist@4.55.9 -- tuist init
✔︎ Start: Create a generated project
✔︎ Name: test
✔︎ Platform: iOS
✔︎ Generated project created [1.9s]
◉ Server
  Would you like use server features (e.g. selective testing, previews)?  Yes (y)  /  No (n)
  You'll need to authenticate and create a project
  ←/→/h/l left/right • enter confirm
```

### System metadata


> nix-shell -p nix-info --run  "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/10fj12280sppcwf846lnh7v0cbd0cpvb-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@DimitarNestorov 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428605
