From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/85] mcporter: 0.9.0 -> 0.10.1
Date: Sun, 24 May 2026 16:41:26 +0000
Message-ID: <523674.patch.9d5bd485b7a2@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/9d5bd485b7a2544b2c95df4878f0233c64bd3689
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `node:os` import to path-discovery.ts patch (upstream removed
the existing import). Drop the lockfile vite specifier postPatch:
upstream now sets vite to 8.0.10 in both package.json and
pnpm-lock.yaml, so the override is no longer needed.

Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/mc/mcporter/plan-ai.patch | 30 +++++++++++++++-----------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/mc/mcporter/plan-ai.patch b/pkgs/by-name/mc/mcporter/plan-ai.patch
index 7e1791022584..b83d969b9e4f 100644
--- a/pkgs/by-name/mc/mcporter/plan-ai.patch
+++ b/pkgs/by-name/mc/mcporter/plan-ai.patch
@@ -9,18 +9,25 @@ separately.
 
 Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
 ---
- src/config/path-discovery.ts | 9 +++++++++
- src/config/read-config.ts    | 7 ++++++-
- 2 files changed, 15 insertions(+), 1 deletion(-)
+ src/config/path-discovery.ts | 10 ++++++++++
+ src/config/read-config.ts    |  7 ++++++-
+ 2 files changed, 16 insertions(+), 1 deletion(-)
 
 diff --git a/src/config/path-discovery.ts b/src/config/path-discovery.ts
 index 1d3b216..6017cbd 100644
 --- a/src/config/path-discovery.ts
 +++ b/src/config/path-discovery.ts
-@@ -26,6 +26,11 @@ export async function listConfigLayerPaths(
+@@ -1,5 +1,6 @@
+ import fsSync from 'node:fs';
+ import fs from 'node:fs/promises';
++import os from 'node:os';
+ import path from 'node:path';
+ import type { LoadConfigOptions } from '../config-schema.js';
+ import { expandHome } from '../env.js';
+@@ -26,6 +27,11 @@ export async function listConfigLayerPaths(
      paths.push(existingHome);
    }
- 
+
 +  const planAiPath = planAiConfigPath();
 +  if (pathExists(planAiPath)) {
 +    paths.push(planAiPath);
@@ -29,10 +36,10 @@ index 1d3b216..6017cbd 100644
    const projectPath = path.resolve(rootDir, 'config', 'mcporter.json');
    if (pathExists(projectPath)) {
      paths.push(projectPath);
-@@ -60,6 +65,10 @@ export function homeConfigCandidates(): string[] {
-   return [path.join(base, 'mcporter.json'), path.join(base, 'mcporter.jsonc')];
+@@ -58,6 +64,10 @@ export function homeConfigCandidates(): string[] {
+   return mcporterConfigCandidates();
  }
- 
+
 +export function planAiConfigPath(): string {
 +  return path.join(os.homedir(), '.mcporter', 'plan-ai.json');
 +}
@@ -50,13 +57,13 @@ index 820f4cb..ed01e83 100644
  import { parseJsonBuffer } from './imports/shared.js';
 -import { homeConfigCandidates, pathExists, pathExistsAsync } from './path-discovery.js';
 +import { homeConfigCandidates, pathExists, pathExistsAsync, planAiConfigPath } from './path-discovery.js';
- 
+
  export type ConfigLayer = {
    config: RawConfig;
 @@ -27,6 +27,11 @@ export async function loadConfigLayers(options: LoadConfigOptions, rootDir: stri
      layers.push({ config: await readConfigFile(existingHome, false), path: existingHome, explicit: false });
    }
- 
+
 +  const planAi = planAiConfigPath();
 +  if (pathExists(planAi)) {
 +    layers.push({ config: await readConfigFile(planAi, false), path: planAi, explicit: false });
@@ -65,6 +72,5 @@ index 820f4cb..ed01e83 100644
    const projectPath = path.resolve(rootDir, 'config', 'mcporter.json');
    if (pathExists(projectPath)) {
      layers.push({ config: await readConfigFile(projectPath, false), path: projectPath, explicit: false });
--- 
+--
 2.53.0
-
