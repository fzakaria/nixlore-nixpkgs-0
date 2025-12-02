From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rss-bridge-cli: throws `The FileCache path is not writable: lib/../cache/` on invocation
Date: Tue, 02 Dec 2025 03:49:10 +0000
Message-ID: <467012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467012
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When trying to run the command `rss-bridge-cli`, it always throws a dump of errors in the output and immediately fails (though exit-code is 0?). In particular, it complains about `The FileCache path is not writable: lib/../cache/`.

### Steps to reproduce

1. Get an environment that uses `rss-bridge-cli`. For example, by `nix-shell -p rss-bridge-cli`
2. Run `rss-bridge-cli`. For instance, the example given in RSS-Bridge's documentation: `rss-bridge-cli action=display bridge=DansTonChat format=Json`.
3. ???
4. Be sad because it doesn't work :(

### Expected behaviour

RSS-Bridge responds to my request

### Screenshots

_No response_

### Relevant log output
```console
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta name="description" content="RSS-Bridge" />
    <title>RSS-Bridge</title>
    <link href="static/style.css?2023-03-24" rel="stylesheet">
    <link rel="icon" type="image/png" href="static/favicon.png">

    <script src="static/rss-bridge.js"></script>
</head>

<body>
    <div class="container">
        <header>
            <a href="./">
                <img width="400" src="static/logo_600px.png">
            </a>
        </header>

        
        <div class="error">

            
            
    <h2>Details</h2>

    <div style="margin-bottom: 15px">
        <div class="error-type">
            <strong>Type:</strong> Exception        </div>

        <div>
            <strong>Code:</strong> 0        </div>

        <div class="error-message">
            <strong>Message:</strong> The FileCache path is not writable: lib/../cache/        </div>

        <div>
            <strong>File:</strong> lib/CacheFactory.php        </div>

        <div>
            <strong>Line:</strong> 55        </div>
    </div>

    <h2>Trace</h2>

            <code>
            #0 index.php(73): RssBridge-&gt;main()        </code>
        <br>
            <code>
            #1 lib/RssBridge.php(23): Container-&gt;offsetGet()        </code>
        <br>
            <code>
            #2 lib/Container.php(22): {closure:/nix/store/2qrsci6xzl4hg4psm7b600c9jhldi19a-rss-bridge-2025-08-05/lib/dependencies.php:15}()        </code>
        <br>
            <code>
            #3 lib/dependencies.php(16): Container-&gt;offsetGet()        </code>
        <br>
            <code>
            #4 lib/Container.php(22): {closure:/nix/store/2qrsci6xzl4hg4psm7b600c9jhldi19a-rss-bridge-2025-08-05/lib/dependencies.php:63}()        </code>
        <br>
            <code>
            #5 lib/dependencies.php(66): CacheFactory-&gt;create()        </code>
        <br>
            <code>
            #6 lib/CacheFactory.php(55)        </code>
        <br>
    
    <br>

    <h2>Context</h2>

    <div>
        <strong>Query:</strong>     </div>

    <div>
        <strong>Version:</strong> 2025-08-05    </div>

    <div>
        <strong>OS:</strong> Linux    </div>

    <div>
        <strong>PHP:</strong> 8.4.15    </div>

    <br>

    <a href="/">Go back</a>
</div>

    </div>
</body>
</html>

[2025-12-02 03:33:44] rssbridge.ERROR Uncaught Exception {
    "type": "Exception",
    "code": 0,
    "message": "The FileCache path is not writable: lib/../cache/",
    "file": "lib/CacheFactory.php",
    "line": 55,
    "url": "http://",
    "trace": [
        "index.php(73): RssBridge->main()",
        "lib/RssBridge.php(23): Container->offsetGet()",
        "lib/Container.php(22): {closure:/nix/store/2qrsci6xzl4hg4psm7b600c9jhldi19a-rss-bridge-2025-08-05/lib/dependencies.php:15}()",
        "lib/dependencies.php(16): Container->offsetGet()",
        "lib/Container.php(22): {closure:/nix/store/2qrsci6xzl4hg4psm7b600c9jhldi19a-rss-bridge-2025-08-05/lib/dependencies.php:63}()",
        "lib/dependencies.php(66): CacheFactory->create()",
        "lib/CacheFactory.php(55)"
    ]
}
```
### Additional context

_No response_

### System metadata

I've tested this on both NixOS and Ubuntu.

Here's the NixOS machine:
- system: `"x86_64-linux"`
- host os: `Linux 6.12.51, NixOS, 26.05 (Yarara), 26.05pre905078.8c29968b3a94`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.31.2`
- channels(root): `"home-manager, nixos"`
- nixpkgs: `/nix/store/a5x3xa9cvrqiqhc1cad8xhl0mzlqh2jv-nixos/nixos`

And here's the Ubuntu 25.04 machine:
- system: `"x86_64-linux"`
- host os: `Linux 6.14.0-36-generic, Ubuntu, 25.04 (Plucky Puffin), nobuild`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.32.2`
- channels(root): `"nixpkgs"`
- nixpkgs: `/nix/store/sqfzxq0p44g9g3bdfx83z691pfvcgkq0-nixpkgs/nixpkgs`

### Notify maintainers

@ymeister

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467012
