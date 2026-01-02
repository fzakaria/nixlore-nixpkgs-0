From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/mediawiki: users systematically logged out when settings are updated
Date: Fri, 02 Jan 2026 19:05:33 +0000
Message-ID: <476338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476338
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I have set-up a mediawiki server (``services.mediawiki.enable = true;``). I set it up and got it working, but I figure I get logged out each time I modify the settings mediawiki settings via Nix.ffff

### Steps to reproduce

1. Set up a mediawiki server via services.mediawiki.
2. Create and log-in to an account
3. Do some change in the setting (such as adding an ``// comment`` in extraConfig;
4. Rebuild the server
5. Reload the page. Notice you are logged out.

### Expected behaviour

I stay logged on my account after configuration change.g

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I have found the cause of this, but I’m not sure of the best way to solve this.
The error is caused by the mediawiki-init service. It does a few migration on the database, which include clearing the cache. Mediawiki uses (by default) the Database cache to store user connection information.
Others option include Apcu (which does not appear to persist data) and memcache (idem)
This occur explicitly in the ``purgeCache`` function of ``DatabaseUpdater.php``

I know there might be occasion when purging the logged in user cache is relavant, but some way to make this less frequent would be good.

I might do the change myself. I’m mostly interested in suggestion before I open a PR. https://www.mediawiki.org/wiki/Object_cache#Session_store suggest that the cache in general should be safe to keep unpurged accross update (and may even be shared between multiple version of mediawiki running at the same time).

I’ll take a look if it possible to configure a cache specifically for user account in the DB that does not get purged.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20260101.c26eb5e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/p76f2w4m3cjgv099q975fxajwa84dw2h-nixos-25.05.806427.32a4e8794210/nixos`

### Notify maintainers

@astro @SuperSandro2000 @tanneberger @gshipunov

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476338
