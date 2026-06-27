From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module system core concepts revision
Date: Sat, 27 Jun 2026 15:03:28 +0000
Message-ID: <536060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536060
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tl;dr: Gathering ideas for combining breaking papercut fixes into a coherent set of interoperable replacements for module system core concepts.

Some names and behaviors in the module system are quirky.
By realigning them into a new set of well thought out names, we could kill some birds with not many stones.
"Let's bundle a set of changes" is of course asking for trouble, but considering backcompat constraints, new names are really the only way forward for some behavioral issues. We're lucky to have new reasonable names available to use, so it's worth evolving these ideas before applying them.
I'm opening this issue for the long term so that more input can be gathered before we consider e.g. moving forward to recommend a replacement to `submodule`. (And I'm not even sure if `submodule` should be formally deprecated ever)
So below is my initial idea of where we could go with this.

----------

New *set* of concepts (some preexisting):
- **configuration**: module system result
  - concrete bunch of values
  - today: `(evalModules p)._type == "configuration"`
- **record**: a simple attrset for the "data" use case
  - declared by an attrset of fields (analogous to options)
  - no `imports` or `options` in definitions - the type is static
  - https://github.com/NixOS/nixpkgs/pull/334680
- **subconfiguration**: module system's main programmability concept, nested. Replacing the use of `submodule` over time.
  - named after what it becomes (as any grammatically singular option type: it's many definitions to *one* option value - `submodule` gets this wrong, as *many* modules make one config)
  - defined as either
    - `submoduleWith { shorthandOnlyDefinesConfig = false; }`
    - or a new composition
      - `record`, inside a
      - self-fixpoint type constructor call, adding (`{ config, options, ... }:`), inside a
      - dynamic configurability type constructor call, adding `{ options = ...; config = ...; imports = ...; }`
- **module**: current `deferredModule`
  - named after what it becomes (this type coerces multiple modules to a *single* module, which is all pretty straightforward)
  - "deferred" was only a necessary qualifier because it needed contrast from the badly named "submodule"

-----

Related issues to consider factoring in
- [x] https://github.com/NixOS/nixpkgs/issues/70638
  - [x] https://github.com/NixOS/nixpkgs/issues/377575
- [ ] https://github.com/NixOS/nixpkgs/issues/410812

-----


-----

cc @hsjobeki @infinisil @MattSturgeon

---
GitHub: https://github.com/NixOS/nixpkgs/issues/536060
