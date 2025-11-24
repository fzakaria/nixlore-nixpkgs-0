From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asmrepl: migrate to by-name and fix racc, upgrade
Date: Mon, 24 Nov 2025 15:26:21 +0000
Message-ID: <464594.r3500981867@nixpkgs.nixlore.dev>
In-Reply-To: <464594@nixpkgs.nixlore.dev>
References: <464594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464594#pullrequestreview-3500981867
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Copilot reviewed 3 out of 5 changed files in this pull request and generated no new comments.

Comments suppressed due to low confidence (1)
**pkgs/by-name/as/asmrepl/Gemfile:8**
* The `racc` and `rbs` gem declarations at lines 4 and 6 are placed outside the `source 'https://rubygems.org' do ... end` block. The `end` statement on line 8 closes the source block that starts on line 1, but lines 4 and 6 are at the same indentation level as line 2, suggesting they should be inside the block. However, they appear after line 3 which seems to close the gem declaration. The correct structure should have all gems inside the source block:
```ruby
source 'https://rubygems.org' do
  gem 'asmrepl'
  gem "racc", "~> 1.8"
  gem "rbs", "~> 3.9"
end
```
---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
