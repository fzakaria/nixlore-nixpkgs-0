From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neo4j: Browser Web UI no longer work
Date: Thu, 12 Mar 2026 15:45:31 +0000
Message-ID: <499292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499292
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The Neo4j Browser web interface (typically hosted at http://localhost:7474/browser/) fails to load. Instead of the interactive UI, the page returns a JSON error response indicating the resource could not be found.

### Steps to reproduce

- Run the neo4j console command.
- Open a web browser and navigate to http://localhost:7474/browser/

### Expected behaviour

The Neo4j Browser interface should load, providing the functional query editor and visualization tools.

### Screenshots

_No response_

### Relevant log output

```console
2026-03-12 15:35:06.190+0000 INFO  Bolt enabled on localhost:7687.
2026-03-12 15:35:06.604+0000 INFO  HTTP enabled on localhost:7474.
2026-03-12 15:35:06.605+0000 INFO  Remote interface available at http://localhost:7474/
2026-03-12 15:35:06.606+0000 INFO  id: 1A072C77835CE83735735ECB47260FBFAF11AD648C0DE5587BC2A46B155AEF57
2026-03-12 15:35:06.607+0000 INFO  name: system
2026-03-12 15:35:06.607+0000 INFO  creationDate: 2026-03-12T15:35:05.154Z
2026-03-12 15:35:06.607+0000 INFO  Started.
```

### Additional context

Error observed:
```
{"errors":[{"code":"Neo.ClientError.Request.Invalid","message":"Not Found"}]}
```

Manual Verification: If I download the official Neo4j tarball manually from the website and run it directly (outside of the Nix store/environment), the Browser UI works perfectly. This suggests a regression or a packaging issue specific to the Nix derivation.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.16, NixOS, 26.05 (Yarara), 26.05.20260312.352540d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/l6am7hlhgz3y1skkji9walqqnp8b1423-source`

### Notify maintainers

@offlinehacker

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499292
