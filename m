From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clion,rider: can no longer be updated due to dependencies on unmaintained components
Date: Thu, 19 Nov 2026 12:50:13 +0000
Message-ID: <590447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590447
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Note: Rider and CLion have no active maintainers at the time of writing. If you want them updated again, please consider helping out. I'm "just" maintaining the general JetBrains tooling and do not have enough experience with .NET/C# to look into this.*

Rider and CLion 2026.3.x started introducing dependencies on the following packages, which were removed from nixpkgs:
- libsoup_2_4 (dropped in #529295)
- webkitgtk_4_0 (dropped in #450065)

These dependencies are added through clion-radler and ReSharper respectively. It's unknown why JetBrains added these dependencies, but it's likely related to CVE-2026-111497, as the update.xml mentions this for CLion:
```xml
<build number="263.7307" version="2026.3.0.1" releaseDate="20261105" fullNumber="263.7307.257">
<message>
<p>The bundled .NET runtime has been updated to version 10.0.14 to address CVE-2026-111497.</p> <p>Please try this build, share your feedback, and report any issues to our <a href="https://youtrack.jetbrains.com/issues/CPP/">issue tracker</a>.</p> <p>Thank you for using CLion!</p>
</message>
```
Our options:

- Reintroduce libsoup_2_4 and webkitgtk_4_0 (even if just scoped to the IDEs, not top-level accessible): Not really an option, since libsoup_2_4 has security vulnerabilities.
- Contact upstream and ask for them to remove these dependencies again
- Patch out whatever functionality relies on these two dependencies
- Try and somehow patch in compatibility with newer libsoup/webkitgtk versions.
- Hope and wait that this is just a temporary workaround and JetBrains will move to a more secure solution.

For the time being, the IDEs have been marked insecure in https://github.com/NixOS/nixpkgs/pull/590462.

See also the discussion in https://github.com/NixOS/nixpkgs/pull/589747

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590447
