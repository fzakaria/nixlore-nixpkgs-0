From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asmrepl: migrate to by-name and fix racc, upgrade
Date: Mon, 24 Nov 2025 14:19:22 +0000
Message-ID: <464594.r3500645286@nixpkgs.nixlore.dev>
In-Reply-To: <464594@nixpkgs.nixlore.dev>
References: <464594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464594#pullrequestreview-3500645286
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR migrates the `asmrepl` package to the new by-name directory structure and modernizes the package definition by removing the `with lib` pattern. It also adds `racc` and `rbs` as dependencies to fix runtime issues.

**Key changes:**
- Migration from `pkgs/development/interpreters/asmrepl` to `pkgs/by-name/as/asmrepl`
- Refactored meta attributes to use explicit `lib.*` references instead of `with lib`
- Added `racc (~> 1.8)` and `rbs (~> 3.9)` dependencies to Gemfile

### Reviewed changes

Copilot reviewed 3 out of 5 changed files in this pull request and generated no comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed asmrepl entry as part of migration to by-name structure |
| pkgs/by-name/as/asmrepl/package.nix | Refactored meta attributes to use explicit `lib.*` references |
| pkgs/by-name/as/asmrepl/gemset.nix | Added new gemset.nix file with asmrepl and fisk gem definitions |
| pkgs/by-name/as/asmrepl/Gemfile.lock | Updated with new dependencies (logger, racc, rbs) and bundler version 2.7.2 |
| pkgs/by-name/as/asmrepl/Gemfile | Added racc and rbs gem dependencies |

Comments suppressed due to low confidence (2)
**pkgs/by-name/as/asmrepl/Gemfile:7**
* The `racc` and `rbs` gems should be declared inside the `source 'https://rubygems.org' do ... end` block (lines 1-3) for consistency, since they come from the same RubyGems source. This follows Ruby bundler best practices where all gems from the same source should be grouped together.

Consider moving these declarations inside the source block:
```ruby
source 'https://rubygems.org' do
  gem 'asmrepl'
  gem "racc", "~> 1.8"
  gem "rbs", "~> 3.9"
end
```
**pkgs/by-name/as/asmrepl/package.nix:18**
* Inconsistent use of `with` pattern. While other attributes use explicit `lib.*` references (lines 17, 19), this line still uses `with lib.maintainers`. For consistency with the rest of the changes, this should be:
```nix
maintainers = [ lib.maintainers.lom ];
```
---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
