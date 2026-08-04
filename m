From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Tue, 04 Aug 2026 11:21:06 +0000
Message-ID: <537215.c5178287895@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-5178287895
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked at your logs: nothing Artifacts-related actually fails there — the 405s are the MCP toolbox endpoints reconnecting, and the MaxListeners warning is the auto-updater. A blank view with a clean console and no trace of the UI in the DOM means the component is never mounted, which reads as in-app feature gating rather than a rendering failure: in Firefox the web frontend serves Artifacts to your Free account, but the desktop shell apparently doesn't — and the two of us who see it working are both on paid plans. Either way it's server/app-side gating, nothing the packaging can influence — agreed it shouldn't hold the merge.
