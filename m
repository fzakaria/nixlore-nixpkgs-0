From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Immich: Problems with machine-learning
Date: Thu, 06 Nov 2025 14:29:11 +0000
Message-ID: <459159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459159
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I upload an image, I see this:
```
Nov 06 14:59:41 host immich[327]: [Nest] 327  - 06.11.2025, 14:59:41   ERROR [Microservices:{"source":"upload","id":"51a05d0a-c020-4127-9b73-26cdf654134d"}] Unable to run job handler (SmartSearch): Error: Machine learning request '{"clip":{"visual":{"modelName":"XLM-Roberta-Large-Vit-B-16Plus"}}}' failed for all URLs
Nov 06 14:59:41 host immich[327]: Error: Machine learning request '{"clip":{"visual":{"modelName":"XLM-Roberta-Large-Vit-B-16Plus"}}}' failed for all URLs
Nov 06 14:59:41 host immich[327]:     at MachineLearningRepository.predict (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/repositories/machine-learning.repository.js:117:15)
Nov 06 14:59:41 host immich[327]:     at async MachineLearningRepository.encodeImage (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/repositories/machine-learning.repository.js:135:26)
Nov 06 14:59:41 host immich[327]:     at async SmartInfoService.handleEncodeClip (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/services/smart-info.service.js:91:27)
Nov 06 14:59:41 host immich[327]:     at async JobService.onJobRun (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/services/job.service.js:199:30)
Nov 06 14:59:41 host immich[327]:     at async EventRepository.onEvent (/nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/dist/repositories/event.repository.js:91:13)
Nov 06 14:59:41 host immich[327]:     at async /nix/store/4pyfnlbarp0jbcy09ykj6bhsi561rdmv-immich-2.2.1/lib/node_modules/immich/node_modules/.pnpm/bullmq@5.61.2/node_modules/bullmq/dist/cjs/classes/worker.js:528:32
```
and at the machine-learning service (seems to be a startup error):
```
Nov 06 14:43:11 host systemd[1]: Started immich machine learning.
Nov 06 14:43:12 host machine-learning[326]: [2025-11-06 14:43:12 +0100] [326] [INFO] Starting gunicorn 23.0.0
Nov 06 14:43:12 host machine-learning[326]: [2025-11-06 14:43:12 +0100] [326] [INFO] Listening at: http://127.0.0.1:3003 (326)
Nov 06 14:43:12 host machine-learning[326]: [2025-11-06 14:43:12 +0100] [326] [INFO] Using worker: immich_ml.config.CustomUvicornWorker
Nov 06 14:43:12 host machine-learning[391]: [2025-11-06 14:43:12 +0100] [391] [INFO] Booting worker with pid: 391
Nov 06 14:43:16 host machine-learning[391]: mkdir -p failed for path /var/empty/.config/matplotlib: [Errno 1] Operation not permitted: '/var/empty/.config'
Nov 06 14:43:16 host machine-learning[391]: Matplotlib created a temporary cache directory at /tmp/matplotlib-hvu6xife because there was an issue with the default path (/var/empty/.config/matplotlib); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.
Nov 06 14:43:17 host machine-learning[391]: [2025-11-06 14:43:17 +0100] [391] [INFO] Started server process [391]
Nov 06 14:43:17 host machine-learning[391]: [2025-11-06 14:43:17 +0100] [391] [INFO] Waiting for application startup.
Nov 06 14:43:17 host machine-learning[391]: [2025-11-06 14:43:17 +0100] [391] [INFO] Application startup complete.
```
I'm using this config for immich:
```nix
services.immich = {
      enable = true;
      port = 8080;
      host = "0.0.0.0";
      mediaLocation = "/mnt/libraries";
      environment = { TZ = "Europe/Berlin"; };
      database = {
        enable = false;
        createDB = false;
        host = "hostname";
        enableVectors = false;
        enableVectorChord = false;
      };
      secretsFile = "${config.age.secrets.immich-secret-file.path}";
    };
```
The other options I configured via UI. I'm using thie CLIP-Model `XLM-Roberta-Large-Vit-B-16Plus` and `antelopev2`.
I see that the machine-learning service is listening on the correct port.
Also I read, that when I omit the option `services.immich.settings` I can use the UI for configuration. Maybe this is not valid for machine-learning?

### Steps to reproduce

Start the immich server and process one image with face recognition again.

### Expected behaviour

No errors

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11-4-pve, NixOS, 25.11 (Xantusia), 25.11.20251102.b3d51a0`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `not found`

### Notify maintainers

@dotlambda @jvanbruegge @Scrumplex @Titaniumtown 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves @Scrumplex 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/459159
