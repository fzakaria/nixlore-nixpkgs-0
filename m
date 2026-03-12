From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.github.copilot-chat: 0.37.6 -> 0.37.9
Date: Thu, 12 Mar 2026 12:25:31 +0000
Message-ID: <497185.c4046354392@nixpkgs.nixlore.dev>
In-Reply-To: <497185@nixpkgs.nixlore.dev>
References: <497185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497185#issuecomment-4046354392
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Did you test that the extension worked for you before merging?

Exactly like in the last update (#489906), VS Code reports to me that this version of the extension is not compatible with the version of VS Code that is currently packaged (1.111.0). The error message is "This extension is using the API proposal 'chatParticipantPrivate' that is not compatible with the current version of VS Code."

This seems strange to me given that the `package.json` file in this copilot-chat release seems to claim compatibility with this version of VS Code:

https://github.com/microsoft/vscode-copilot-chat/blob/8353ef231154b615e2b7d4667126534d737cf41b/package.json#L26

That being said, it seems to indicate that extra-care is needed when merging this kind of PR.

~~Given that there will be no new version of VS Code for several days, if others than me have the same issue, then I suggest reverting this update.~~

EDIT: I tried reverting the update and downgrading to 0.37.6, and it's still showing as incompatible with VS Code 1.111.0. On the other hand, reverting VS Code to version 1.109.5 did solve the compatibility issue :shrug:
