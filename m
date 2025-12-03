From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit: 351 -> 352
Date: Wed, 03 Dec 2025 06:27:41 +0000
Message-ID: <466564.c3605295831@nixpkgs.nixlore.dev>
In-Reply-To: <466564@nixpkgs.nixlore.dev>
References: <466564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466564#issuecomment-3605295831
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @andre4ik3 I found it relies on many util-linux commands. Could you check if util-linux should be added to the wrapper? https://github.com/search?q=repo%3Acockpit-project%2Fcockpit%20cockpit.spawn&type=code

When a session is launched it sets the PATH to `default_session_path` which in our case is currently:

```
    "--with-default-session-path=/run/wrappers/bin:/run/current-system/sw/bin"
```

So it finds everything correctly, as long as `util-linux` is in the system path.

Since Cockpit is an interactive tool, I think it makes sense to use the system path here (e.g. it has a interactive terminal as well, though I'm not sure it pulls its PATH from `default_session_path`). But in PR #465963 the session path gets changed anyway for plugin support, maybe it would also be useful to add util-linux as an explicit dependency there.
