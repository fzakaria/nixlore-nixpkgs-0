From: "oeilvert1997" <oeilvert1997@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/librechat: MONGO_URI default is missing the database name
Date: Tue, 15 Sep 2026 12:55:26 +0000
Message-ID: <563577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563577
X-GitHub-Login: oeilvert1997
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When using `services.librechat.enableLocalDB = true`, the module sets
`services.librechat.env.MONGO_URI` to `mongodb://localhost:27017`
(without a database name):

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/librechat.nix#L290

Since the MongoDB connection string has no database name, the
MongoDB driver used by LibreChat falls back to the default database
name `test`. As a result, all conversations, messages, users, etc.
are silently written to the `test` database instead of a dedicated
`LibreChat` database.

This is surprising and easy to miss, since LibreChat itself works
fine from the user's perspective — chats are saved and can be read
back — so nothing looks wrong until you inspect the database
directly with `mongosh` / `show dbs`.

I initially thought I had lost chat history / user sessions after a
routine restart, and spent a while investigating container
restarts, OOM, disk space, etc. before finding that the data was
simply sitting in the `test` database instead of `LibreChat`.

### Steps to reproduce

1. Set `services.librechat.enableLocalDB = true;` and deploy.
2. Sign up and create a conversation.
3. Connect with `mongosh`, run `show dbs`.
4. Observe that the conversation data is stored in the `test`
   database, not in a `LibreChat` (or similarly named) database.

### Expected behaviour

The `MONGO_URI` generated when `enableLocalDB = true` should include
an explicit database name, e.g.
`mongodb://localhost:27017/LibreChat`, so that data is stored in a
predictable, dedicated database rather than falling back to `test`.

### Screenshots

_No response_

### Relevant log output

```console
test> show dbs
admin    40.00 KiB
config  108.00 KiB
local    72.00 KiB
test      2.94 MiB
test> use test
switched to db test
test> db.conversations.countDocuments()
4
test> db.messages.countDocuments()
38
```

### Additional context

Workaround: override the value with `lib.mkForce`:

    services.librechat.env.MONGO_URI =
      lib.mkForce "mongodb://127.0.0.1:27017/LibreChat";

Happy to submit a PR fixing the default if that's welcome.

---
*This issue report was drafted with the assistance of an LLM-based AI
tool (Claude). All technical claims, logs, and reproduction steps
were personally verified by me on my own system before submission.*

### System metadata

- Nixpkgs version: nixos-unstable, commit 8ce4ef6cb6f871616146b9fe26d2a5ae594e94fe
- System: aarch64-linux (running inside a systemd-nspawn NixOS
  container on an OCI aarch64 host)

### Notify maintainers

@gepbird @rrvsh

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563577
