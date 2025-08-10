From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Supporting AWS ECR registries with OCI Containers registry login
Date: Sun, 10 Aug 2025 23:43:48 +0000
Message-ID: <432652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432652
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today, NixOS has three options for OCI Containers registries:

* virtualisation.oci-containers.containers.<name>.login.registry
* virtualisation.oci-containers.containers.<name>.login.passwordFile
* virtualisation.oci-containers.containers.<name>.login.username

The `passwordFile` option assumes a static password. However, [AWS ECR](https://docs.aws.amazon.com/AmazonECR/latest/userguide/registry_auth.html) uses short-lived (up to 12 hours) token to log in. Accessing the registry is a two-step process:

1. Use your IAM credentials to create the token: `aws ecr get-login-password ...`
2. Use the token to access the registry: `docker login ...`

We need `virtualisation.oci-containers...login` to support short-lived credentials, such as a new option named `passwordCommand` that could be configured to run `aws ecr get-login-password`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/432652
