From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: godot: 3rd party libraries patches
Date: Wed, 01 Apr 2026 12:00:50 +0000
Message-ID: <505677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505677
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @corngood,

I originally liked the idea of using nixpkgs libraries to speed up Godot builds, but I’ve realized many of those libraries are custom‑patched by Godot. That creates a risk of behavior differences, and since I rely on this build for upstream issue reporting, I need it to stay close to official Godot.

I think we should be more selective:
- favor nixpkgs libraries when no Godot patch exist
- for patched dependencies only replace dependencies that have a meaningful impact on build times
- stick with Godot’s bundled libraries for the rest

Mimicking Godot’s patches adds maintenance work and ties us to specific commits—it’s probably not worth it except for a few heavy dependencies.

I’d like to hear your thoughts on this before I consider a PR.

Thanks!

Reference:
- https://github.com/godotengine/godot/tree/master/thirdparty

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505677
