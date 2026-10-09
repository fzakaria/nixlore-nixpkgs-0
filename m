From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins: fix update script writing wrong zipHash
Date: Fri, 09 Oct 2026 16:41:43 +0000
Message-ID: <572162.c6085179964@nixpkgs.nixlore.dev>
In-Reply-To: <572162@nixpkgs.nixlore.dev>
References: <572162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572162#issuecomment-6085179964
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If Grafana stops publishing the archive a
package needs, the update fails instead of writing a wrong hash, and
switching the package's zipHash shape is left as a packaging decision.

I don't like this. Nobody has time to pay attention to Ryan's logs, which
means that in the long run some of the packages will "simply" stop being
updated until the next time somebody notices. By the time I noticed
update script was broken and fixed the update script in https://github.com/NixOS/nixpkgs/pull/288642 some of the plugins hadn't been updated for *years*.

I would rather Ryan submit an update and see it fail to build, which
is then an immediate call to action that something has to be done.

(Even better would be if the script replaced the entire `zipHash` attrset as needed,
but that feels like it'd be hard to implement…)

---

That said, last update for this package might have been not made via the
update script at all? cf. https://github.com/NixOS/nixpkgs/pull/536320
