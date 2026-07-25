From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine: sign app bundle with stable identifier for TCC persistence
Date: Sat, 25 Jul 2026 16:17:41 +0000
Message-ID: <545653.c5079224976@nixpkgs.nixlore.dev>
In-Reply-To: <545653@nixpkgs.nixlore.dev>
References: <545653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545653#issuecomment-5079224976
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant Nice find, let's try that to fix #514418

---

For some reason, I cannot comment on the issue anymore, it says "User is blocked".

issue comment error
The UI error only says "There was a problem saving your comment. Please try again."

Needed to inspect the network requests. From `POST` on `https://github.com/_graphql`
```json
{
  "data": {
    "addComment": null
  },
  "errors": [
    {
      "type": "UNPROCESSABLE",
      "path": [
        "addComment"
      ],
      "locations": [
        {
          "line": 4,
          "column": 3
        }
      ],
      "message": "User is blocked"
    }
  ],
  "extensions": {
    "query_owning_catalog_service": "issues"
  }
}
```
Similar with reactions: "maxbrunet does not have the correct permissions to execute `AddReaction`"

issue comment reaction error
```json
{
  "data": {
    "addReaction": null
  },
  "errors": [
    {
      "type": "FORBIDDEN",
      "path": [
        "addReaction"
      ],
      "locations": [
        {
          "line": 4,
          "column": 3
        }
      ],
      "message": "maxbrunet does not have the correct permissions to execute `AddReaction`"
    }
  ],
  "extensions": {
    "query_owning_catalog_service": "issues"
  }
}
```
Maybe some recent changes in the org or repo policies, not sure if this is intended. The GitHub UI/UX handling of it likely is not.
